From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building package with bazel and clang fails due to C++ headers not found
Date: Tue, 14 Dec 2021 09:43:31 +0000
Message-ID: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[...] if I add `pkgs.bazel` to my shell.nix and try to build my project, I get errors loading headers, e.g.
```
external/com_google_protobuf/src/google/protobuf/descriptor_database.h:40:10: fatal error: 'map' file not found
#include <map>
```
I can resolve this by adding _both_ clang _and_ gcc to my shell.nix. Not one or the other, but both. Which feels very odd.

And unfortunately for me, having both gcc and clang present breaks other things (building ruby native extensions).

_Originally posted by @andrewhamon in https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-883622043_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150655
