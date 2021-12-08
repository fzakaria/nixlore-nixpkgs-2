From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage cannot cross-compile anymore
Date: Wed, 08 Dec 2021 10:41:21 +0000
Message-ID: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons that I do not understand, ``buildRustPackage`` attempts to build ``openssh`` when cross-compiling. This now fails as of current ``master`` and ``release-21.11``. It used to work on nixpkgs 0f4b4b85d959200f52c16bbb74036994e7db5f74.
I'm not sure if ``openssh`` should be fixed, or if ``buildRustPackage`` should not attempt to cross-compile ``openssh`` in the first place.

Issue can be reproduced with:
```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A pkgsCross.mingwW64.rink
```
(Note that it builds correctly and runs with 0f4b4b85d959200f52c16bbb74036994e7db5f74 despite marked as "unsupported")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149593
