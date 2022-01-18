From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcxx: internal <version> include is found in build directory
Date: Tue, 18 Jan 2022 09:54:25 +0000
Message-ID: <155458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155458
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libcxx internally includes "version":
```
sed -ne '37p' /nix/store/bb0bgspj580fghgzv9d9zvk5k9nn98d3-libcxx-11.1.0-dev/include/c++/v1/cstddef
#include <version>
```
This leads to a build failure when software distribution contains a file named "version" that ends up being included because an `-I` flag takes precedence over `-isystem`.

Examples:
 - https://github.com/NixOS/nixpkgs/pull/153113
 - https://hydra.nixos.org/build/163485122
 - https://github.com/pysathq/pysat/pull/102
 - #155415
 - qutebrowser/qtwebengine https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041041940
 - nanodbc https://github.com/NixOS/nixpkgs/pull/161196#issuecomment-1047145879

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155458
