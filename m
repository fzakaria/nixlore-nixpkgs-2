From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt514.qtbase: add fix build for gcc-11 (upstream backports)
Date: Mon, 29 Nov 2021 10:16:15 +0000
Message-ID: <147835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147835
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build on `gcc-11` fails as:

    $ nix build --impure --expr 'with import ./. {}; qt514.qtbase.override { stdenv = gcc11Stdenv; }'
    ...
    src/corelib/global/qendian.h:333:54: error: incomplete type 'std::numeric_limits' used in nested name specifier
      333 |     { return QSpecialInteger(std::numeric_limits<T>::min()); }
          |                                                      ^~~

Not applying patches as is as they have minor whitespace conflicts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147835
base-commit: 9a4ad480ec00f28e9d4d7e8a82f4d3be9a0bdbee
