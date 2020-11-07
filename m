From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?isl:_make_package_bit-by-bit_reproducible:_rodata.=E2=80=8Bcst1?= =?utf-8?q?6_sections?=
Date: Sat, 07 Nov 2020 13:40:17 +0000
Message-ID: <103083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103083
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building the same isl derivation on multiple machines currently doesn't always produce bit-by-bit identical output.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A isl --check

**Expected behavior**

`nix-build -A isl --check` should succeed everywhere.

Right now this actually succeeds on my machine, but apparently not on the machine that produces https://r13y.com/

**Additional context**

One thing that is interesting in the diffoscope output is that there are `rodata.​cst16` sections on one and not on the other. Apparently these are sections for 16-bits read-only constants. Perhaps there is some optimization flag for the compiler that does not behave reproducibly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103083
