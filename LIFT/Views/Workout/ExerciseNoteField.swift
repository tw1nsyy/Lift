import SwiftUI

/// A short note under an exercise. The note of the previous session is carried into the next workout.
struct ExerciseNoteField: View {
    @Bindable var entry: WorkoutExercise
    var carriedFromLast = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if carriedFromLast {
                Label(tr("From last workout"), systemImage: "pin.fill")
                    .font(.lift(11, .semibold))
                    .foregroundStyle(Theme.accent)
            }
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "note.text")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
                    .padding(.top, 2)
                TextField(tr("Note for next time"), text: $entry.note, axis: .vertical)
                    .font(.lift(13, .medium))
                    .lineLimit(1...5)
            }
        }
        .padding(10)
        .background(Theme.cardHigh, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
