From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4-dev: 4147 -> 4148
Date: Fri, 31 Mar 2023 19:50:07 +0000
Message-ID: <221899.c1492513756@nixpkgs.nixlore.dev>
In-Reply-To: <221899@nixpkgs.nixlore.dev>
References: <221899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221899#issuecomment-1492513756
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it appears to crash:
```
traps: git_thread[1116276] general protection fault ip:7ffff7959f8d sp:7fffd3af3418 error:0 in libc.so.6[7ffff7828000+176000]
```
```
(gdb) bt full
#0  __memcpy_avx_unaligned_erms () at ../sysdeps/x86_64/multiarch/memmove-vec-unaligned-erms.S:273
No locals.
#1  0x00005555558e59cb in ?? ()
No symbol table info available.
#2  0x00005555559454f6 in ?? ()
No symbol table info available.
#3  0x0000555555d52514 in ?? ()
No symbol table info available.
#4  0x00005555559c52ff in ?? ()
No symbol table info available.
#5  0x0000555555a89ac6 in ?? ()
No symbol table info available.
#6  0x00007ffff7888e86 in start_thread (arg=<optimized out>) at pthread_create.c:442
        ret = <optimized out>
        pd = <optimized out>
        out = <optimized out>
        unwind_buf = {cancel_jmp_buf = {{jmp_buf = {140737488324368, 8757651294543309021, 140737346309024, 140736744879680, 11, -64, -8757590129037645603, -8757669064384943907}, mask_was_saved = 0}}, priv = {
            pad = {0x0, 0x0, 0x0, 0x0}, data = {prev = 0x0, cleanup = 0x0, canceltype = 0}}}
        not_first_call = <optimized out>
#7  0x00007ffff790fd30 in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:81
No locals.
```
Opened https://github.com/sublimehq/sublime_text/issues/5923
