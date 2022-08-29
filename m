From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Mon, 29 Aug 2022 07:22:19 +0000
Message-ID: <185297.c1229881420@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1229881420
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New failures:

- [x] dmd: https://github.com/NixOS/nixpkgs/pull/189087
  * fails tests: https://hydra.nixos.org/build/188843476 (2 test failures)
  * upstream issue: https://issues.dlang.org/show_bug.cgi?id=23317

UPDATE: it's a minor output change difference. `objdump` stopped inserting whitespace after `ret` instruction and broke `expected`/`actual` comparison:
```
dmd/test $ diff -u ./test_results/compilable/cdcmp_0.o.dump.sanitized ./compilable/extra-files/cdcmp.out
 Disassembly of section .text.d_dso_init:

@@ -1069,5 +1069,5 @@
   1c:  6a 01                   push   0x1
   1e:  48 8b fc                mov    rdi,rsp
   21:  e8 00 00 00 00          call   26 <.text.d_dso_init+0x26>
-  26:  c9                      leave
-  27:  c3                      ret<whitespace>
+  26:  c9                      leave
+  27:  c3                      ret
```
