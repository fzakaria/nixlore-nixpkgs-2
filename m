From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] yices: 2.6.1 -> 2.6.3
Date: Mon, 11 Oct 2021 07:58:07 +0000
Message-ID: <141241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141241
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build on clang-12:

    $ nix-build -E 'with import ./. {}; yices.override { stdenv = clang12Stdenv; }'
    ld: ../build/x86_64-pc-linux-gnu-release/lib/libyices.a(smt2_commands.o):(.bss+0x2b0):
      multiple definition of `smt2_opcodes_t';
        ../build/x86_64-pc-linux-gnu-release/obj/frontend/yices_smt2.o:(.bss+0x254):
          first defined here

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141241
base-commit: fa06e34c5ee07fb01caf2255d04cdd51e2404eba
