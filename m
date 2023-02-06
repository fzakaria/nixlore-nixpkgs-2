From: "timfenney" <timfenney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing Manual text is awkward
Date: Mon, 06 Feb 2023 19:18:15 +0000
Message-ID: <214989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214989
X-GitHub-Login: timfenney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Manual text is present in 2 places. This presents friction:

- a dev must update the text in 2 places, perhaps by a build step
- if a code reviewer suggests text changes, they must be suggested in 2 places, and accepted in 2 places (my last code review had suggestions in 1 place, for which I made corresponding changes in the 2nd)

## Technical details

For example, the Manual sources can be edited in a file such as: `nixos/doc/manual/configuration/config-file.section.md`.
For CI to succeed, corresponding updates must be performed in: `nixos/doc/manual/from_md/configuration/config-file.section.xml`.

## Proposal
CI already builds the xml to sanity check the xml checked in by developers. I propose the CI builds the relevant xml, instead of the developers. The file path to the built xml files can be added to a `.gitignore` so they are not checked in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214989
