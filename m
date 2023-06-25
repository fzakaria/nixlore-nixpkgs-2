From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Sun, 25 Jun 2023 21:19:20 +0000
Message-ID: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The upgrade to matrix-synapse 1.86.0 is causing a failure when used on at least a number of systems outside of nix https://github.com/matrix-org/synapse/issues/15809

`sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id` is the specific error

I'm having this issue as well when I did the upgrade. I have identical output to the issue above. This version has been backported to 22.11 and 23.05.

This is an original software error, I do not know what can be done on this end - thought it was worth reporting here in case anyone has the same error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade from matrix-synapse 1.85.2 to the current 23.05/22.11 commits
2. When service starts, the above issue happens causing the server to not be able to start

### Expected behavior

Service is able to start.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I have currently locked my nix flake to commit to 4bbecb600a1c753bd04c63a6d3a237b8f9fc1949 to keep at the previous version for now.

### Notify maintainers

@ma27 @fadenb @mguentner @ralith @dandellion @sumnerevans

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239833
