From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] medusa: unstable-2018-12-16 -> unstable-2021-01-03
Date: Sun, 16 Jan 2022 11:44:16 +0000
Message-ID: <155206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155206
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build against -fno-common toolchains
like clang-12:

    $ nix build --impure --expr 'with import ./.{}; medusa.override { stdenv = clang12Stdenv; }' -L
    ...
    medusa-unstable> ld: ../medusa-trace.o:/build/source/src/modsrc/../../src/medusa.h:67:
      multiple definition of `ptmFileMutex'; cvs.o:/build/source/src/modsrc/./../medusa.h:67: first defined here

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155206
base-commit: d0a7fc845df6ae2fc58dc0539361ca6082dbe138
