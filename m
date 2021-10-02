From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aerospike: drop blanket -Werror
Date: Sat, 02 Oct 2021 18:22:52 +0000
Message-ID: <140306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140306
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time -Werror causes build error on gcc-11:

    $ nix build --impure --expr 'with import ./. {}; aerospike.override { stdenv = gcc11Stdenv; }'
    ...
    fabric/clustering.c: In function 'msg_succession_list_field_set.constprop':
    fabric/clustering.c:3750:9: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
     3750 |         msg_set_buf(msg, field, (uint8_t*)succession_buffer, buffer_size,
          |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     3751 |                         MSG_SET_COPY);
          |                         ~~~~~~~~~~~~~

Let's drop -Werror and stop adding downstream -Wno-error= workarounds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140306
base-commit: 040ddaf3b00e7df253f342c1bbc07c5df060c12a
