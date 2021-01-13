From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC Cross Compiler Strip
Date: Wed, 13 Jan 2021 16:56:02 +0000
Message-ID: <109295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109295
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently cross compiler toolchains using gcc set dontStrip = true. This leads to larger closures, especially for C++ projects targeting other architectures using musl as the libc.

**To Reproduce**
Steps to reproduce the behavior:
1. build any software with crossSystem set to a different target arch, see gcc has -debug added, and all debug symbols
2. If you choose musl and build a C++ project you'll see the unexpected closure contained glib through the debug symbols and musl -dev package containing scripts pointing to bash which needs glibc.

**Expected behavior**
1. Only build -debug variant when override is set
2. Not have stray references to glibc from musl-dev (this can be done by setting dontPatchShebangs in musl's build)

**Additional context**
The root of the problem seems to stem from strip.sh using the same strip binary for both libraries and binaries, where in a cross compiler toolchain what probably should happen is the target strip should be used against libraries, and the host strip should be used against binaries.

**Notify maintainers**
@Synthetica9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109295
