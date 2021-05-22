From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sat, 22 May 2021 09:25:06 +0000
Message-ID: <123989.c846381138@nixpkgs.nixlore.dev>
In-Reply-To: <123989@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-846381138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My blind guess is, that it somehow breaks TLS:
```
gef➤  context
[ Legend: Modified register | Code | Heap | Stack | String ]
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── registers ────
$rax   : 0xffffffffffffffc0
$rbx   : 0x0
$rcx   : 0x0
$rdx   : 0x0
$rsp   : 0x00007fffffff9060  →  0x0000000000000000
$rbp   : 0x00007fffffff9150  →  0x00007ffff7fd1495  →  "get-dynamic-info.h"
$rsi   : 0x00007ffff7fcd350  →  "%s%s%s:%u: %s%sAssertion `%s' failed.\n%n"
$rdi   : 0x00007ffff7fe10c0  →  0x000000006362696c ("libc"?)
$rip   : 0x00007ffff7f5115c  →  <__dcigettext+108> mov eax, DWORD PTR fs:[rax]
$r8    : 0x0
$r9    : 0x5
$r10   : 0x6ffffdff
$r11   : 0x6ffffe32
$r12   : 0x92
$r13   : 0x00007ffff7fe10c0  →  0x000000006362696c ("libc"?)
$r14   : 0x00007ffff7f45000  →  0x03010102464c457f
$r15   : 0x00007ffff7ffc160  →  0x00007ffff7f45000  →  0x03010102464c457f
$eflags: [zero CARRY PARITY ADJUST SIGN trap INTERRUPT direction overflow RESUME virtualx86 identification]
$cs: 0x0033 $ss: 0x002b $ds: 0x0000 $es: 0x0000 $fs: 0x0000 $gs: 0x0000
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── stack ────
0x00007fffffff9060│+0x0000: 0x0000000000000000   ← $rsp
0x00007fffffff9068│+0x0008: 0x0000000000000000
0x00007fffffff9070│+0x0010: 0x0000000000000000
0x00007fffffff9078│+0x0018: 0x0000000000000000
0x00007fffffff9080│+0x0020: 0x0000000000000000
0x00007fffffff9088│+0x0028: 0x0000000000000000
0x00007fffffff9090│+0x0030: 0x0000000000000000
0x00007fffffff9098│+0x0038: 0x0000000000000000
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── code:x86:64 ────
   0x7ffff7f5114b <__dcigettext+91> mov    rax, 0xffffffffffffffc0
   0x7ffff7f51152 <__dcigettext+98> mov    rbx, 0x0
   0x7ffff7f51159 <__dcigettext+105> mov    r13, rdi
 → 0x7ffff7f5115c <__dcigettext+108> mov    eax, DWORD PTR fs:[rax]
   0x7ffff7f5115f <__dcigettext+111> mov    DWORD PTR [rbp-0xc4], eax
   0x7ffff7f51165 <__dcigettext+117> test   rbx, rbx
   0x7ffff7f51168 <__dcigettext+120> je     0x7ffff7f51182 <__dcigettext+146>
   0x7ffff7f5116a <__dcigettext+122> lea    rdi, [rip+0xaccef]        # 0x7ffff7ffde60 <__libc_setlocale_lock>
   0x7ffff7f51171 <__dcigettext+129> call   0x7ffff7f4e090
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── threads ────
[#0] Id 1, Name: "main", stopped 0x7ffff7f5115c in __dcigettext (), reason: SIGSEGV
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── trace ────
[#0] 0x7ffff7f5115c → __dcigettext()
[#1] 0x7ffff7f502ce → __assert_fail()
[#2] 0x7ffff7f90415 → _dl_relocate_static_pie()
[#3] 0x7ffff7f4f3b8 → __libc_start_main()
[#4] 0x7ffff7f4ee1a → _start()
───────────────────────────────────
```
