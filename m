From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sasquatch: pass -fcommon to fix build on -fno-common toolchains
Date: Sat, 27 Nov 2021 22:05:57 +0000
Message-ID: <147627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147627
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build on clang-12 or upstream gcc-12 fails as:

    $ nix build --impure --expr 'with import ./. {}; sasquatch.override { stdenv = clang12Stdenv; }' -L
    ...
    c++   ./LZMA/lzmalt/*.o ... -o sasquatch
    ld: squashfs-tools/./error.h:34: multiple definition of `verbose'; unsquashfs.o:error.h:34: first defined here

Until upstream fixes it by fixing `verbose` variable declaration at:
  https://github.com/devttys0/sasquatch/pull/44
and fork rebases let's set `-fcommon` explicitly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147627
base-commit: 16eb003524804f7c6d6f522a238e8ab2557eedf9
