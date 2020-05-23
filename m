From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Sat, 23 May 2020 20:00:33 +0000
Message-ID: <88584.c633128682@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-633128682
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I tend to think this is indeed an upstream issue. I tried to investigate it with gdb but I didn't manage to figure out what's going on after I run

I had the same problem with gdb. The problem was that the mpv executable is not an ELF binary, but a shell script wrapping it. I set the wrapped environment variables inside my shell:

```bash
export LUA_CPATH='/nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/lib/lua/5.2/?.so'${LUA_CPATH:+';'}$LUA_CPATH
export LUA_PATH='/nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/share/lua/5.2/?.lua'${LUA_PATH:+';'}$LUA_PATH
```

and then ran gdb to the .mpv-wrapped, that is the actual ELF binary:

```gdb
gdb /nix/store/xgz19jvhjhlrnqnrxlv9ap3w2c0qyfhr-mpv-0.32.0/bin/.mpv-wrapped
(gdb) r /dev/null --script=/tmp/script.lua
Starting program: /nix/store/xgz19jvhjhlrnqnrxlv9ap3w2c0qyfhr-mpv-0.32.0/bin/.mpv-wrapped /dev/null --script=/tmp/script.lua
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libthread_db.so.1".
[New Thread 0x7ffff0b34700 (LWP 21676)]
[New Thread 0x7ffff0333700 (LWP 21677)]
[New Thread 0x7fffefb32700 (LWP 21678)]
[New Thread 0x7fffef331700 (LWP 21679)]
[New Thread 0x7fffeeb30700 (LWP 21680)]
[New Thread 0x7fffee32f700 (LWP 21681)]

Thread 7 "mpv/lua script " received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffee32f700 (LWP 21681)]
0x00007ffff15792d0 in socket_getops_byname () from /nix/store/xa0wiy8296y7hi6a45f3hzz13placplp-samba-4.12.2/lib/samba/libsamba-sockets-samba4.so
(gdb) bt
#0  0x00007ffff15792d0 in socket_getops_byname () from /nix/store/xa0wiy8296y7hi6a45f3hzz13placplp-samba-4.12.2/lib/samba/libsamba-sockets-samba4.so
#1  0x00007ffff1579390 in socket_create () from /nix/store/xa0wiy8296y7hi6a45f3hzz13placplp-samba-4.12.2/lib/samba/libsamba-sockets-samba4.so
#2  0x00007fffedb2573b in inet_trycreate () from /nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/lib/lua/5.2/socket/core.so
#3  0x00007fffedb264ff in tcp_create () from /nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/lib/lua/5.2/socket/core.so
#4  0x00007ffff4f74f6e in luaD_precall () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#5  0x00007ffff4f80c07 in luaV_execute () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#6  0x00007ffff4f75328 in luaD_call () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#7  0x00007ffff4f713db in lua_callk () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#8  0x00000000004a0391 in load_scripts ()
#9  0x00007ffff4f74f6e in luaD_precall () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#10 0x00007ffff4f752f2 in luaD_call () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#11 0x00007ffff4f7489c in luaD_rawrunprotected () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#12 0x00007ffff4f7557f in luaD_pcall () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#13 0x00007ffff4f714a7 in lua_pcallk () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#14 0x00000000004a1980 in run_lua ()
#15 0x00007ffff4f74f6e in luaD_precall () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#16 0x00007ffff4f752f2 in luaD_call () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#17 0x00007ffff4f7489c in luaD_rawrunprotected () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#18 0x00007ffff4f7557f in luaD_pcall () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#19 0x00007ffff4f714a7 in lua_pcallk () from /nix/store/w2bz5agszxvwcsq8qps07w4nd9vd8s6j-lua-5.2.4/lib/liblua.so.5.2
#20 0x00000000004a1df3 in load_lua ()
#21 0x00000000004a8cd6 in script_thread ()
#22 0x00007ffff5ed1edd in start_thread () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libpthread.so.0
#23 0x00007ffff4844a4f in clone () from /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6
```

The backtrace indicates that luasocket's `inet_trycreate` function is called, and then it calls libsamba's `socket_create`. I guess that `inet_trycreate` tried to call luasocket's `socket_create` but libsmba's `socket_create` was called instead.

I don't have any idea why this might be happening.
