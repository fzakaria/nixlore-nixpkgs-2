From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 04:39:14 +0000
Message-ID: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
For one, reverts https://github.com/NixOS/nixpkgs/pull/247848.

This was a bit too ambitious, as reported in https://github.com/NixOS/nixpkgs/pull/247937 and other issues, because no warnings were previously triggered when `string` was nested e.g. `attrsOf string`, `nullOr string`, etc.

Support for nested type deprecation warnings was introduced in https://github.com/NixOS/nixpkgs/pull/99132, but had to be reverted in https://github.com/NixOS/nixpkgs/pull/121816 because it caused infinite recursion for some users, and I couldn't remember that it was reverted.

Instead this PR switches `strings` to emit a warning using `lib.warn` instead. This will cause a poorer error message without option location information, but it will catch all uses of its use, hopefully allowing an actual error within a few years, any day now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248278
base-commit: b4c7b7e5aab416e39eeed8944b64416a71fca0d4
