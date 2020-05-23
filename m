From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Sat, 23 May 2020 07:44:51 +0000
Message-ID: <88584.c633002479@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-633002479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happens because both luasocket and samba export symbols with the same name (such as socket_listen and socket_create). When the luasocket C code attempts to call its own functions, it will end up calling samba functions.

Interesting suspicion, but I I don't understand how you reached this conclusion - the wrapper has in the environment `LUA_CPATH` and `LUA_PATH` while samba's symbols are supposed to be linked "hardly" as reported by `ldd` - without any relation to the environment.

The wrapper makes mpv run with `LUA_CPATH` and `LUA_PATH` containing both the user's (if already set) search directories and the luasocket and lua search paths that were used in the build of mpv.

Initially, I had the suspicion that if I'll unset my own `LUA_CPATH` and `LUA_PATH` environment, and let only the wrapper's environment influence it won't segfault, but I was wrong, it still segfaults.

I think that the original intention behind the wrapper's adding this to the environment:

```sh
export LUA_CPATH='/nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/lib/lua/5.2/?.so'${LUA_CPATH:+';'}$LUA_CPATH
export LUA_PATH='/nix/store/h39qvnwi99vc78c0dzv02ldr9lxa7nay-lua-5.2.4-env/share/lua/5.2/?.lua'${LUA_PATH:+';'}$LUA_PATH
```

Was to make everyone be able to write Lua scripts that load luasocket, and indeed without this environment (and without it being preset in the environment), loading that example script fails due to unfound `luasocket.lua`, as expected.

Anyway, I tend to think this is indeed an upstream issue. I tried to investigate it with gdb but I didn't manage to figure out what's going on after I `run`:

```
Reading symbols from /nix/store/8qfz80qadzind5rxr38mgmdjb9y5c1f2-mpv-0.32.0/bin/mpv...

warning: Loadable section ".dynstr" outside of ELF segments
(ins)(gdb) run
Starting program: /nix/store/8qfz80qadzind5rxr38mgmdjb9y5c1f2-mpv-0.32.0/bin/mpv ./result/bin/mpv
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libthread_db.so.1".
[New Thread 0x7ffff0b32700 (LWP 24180)]
[New Thread 0x7ffff0331700 (LWP 24181)]
[New Thread 0x7fffefb30700 (LWP 24182)]
[New Thread 0x7fffef32f700 (LWP 24183)]
[New Thread 0x7fffeeb2e700 (LWP 24184)]
[New Thread 0x7fffedf6b700 (LWP 24185)]
[Thread 0x7fffedf6b700 (LWP 24185) exited]
Failed to recognize file format.


Exiting... (Errors when loading file)
[Thread 0x7fffefb30700 (LWP 24182) exited]
[Thread 0x7fffef32f700 (LWP 24183) exited]
[Thread 0x7ffff0331700 (LWP 24181) exited]
[Thread 0x7fffeeb2e700 (LWP 24184) exited]
[Thread 0x7ffff0b32700 (LWP 24180) exited]
[Inferior 1 (process 24153) exited with code 02]
(ins)(gdb) bt
No stack.
```
