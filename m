From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] edk2: pull upstream brotli fix for gcc-11
Date: Mon, 01 Nov 2021 16:11:31 +0000
Message-ID: <144137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the patch build on gcc-11 failed as:

    $ nix build --impure --expr 'with import <nixpkgs> {}; edk2.override { stdenv = gcc11Stdenv; }'
    brotli/c/dec/decode.c:2034:14: error:
      argument 4 of type 'uint8_t *' {aka 'unsigned char *'} declared as a pointer [-Werror=vla-parameter]
      2034 |     uint8_t* decoded_buffer) {
           |     ~~~~~~~~~^~~~~~~~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144137
base-commit: b165ce0c4efbb74246714b5c66b6bcdce8cde175
