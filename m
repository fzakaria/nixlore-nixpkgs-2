From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sat, 03 Jun 2023 13:36:57 +0000
Message-ID: <165188.c1574956220@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1574956220
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very much necroing this, but more development
```
#0  do_lookup_x (undef_name=undef_name@entry=0x7f43d947502f "FreePixmap", new_hash=new_hash@entry=2264612598,
    old_hash=old_hash@entry=0x7ffd9f8573f8, ref=0x7f43d9472f30, result=result@entry=0x7ffd9f857400, scope=<optimized out>, i=0, version=0x0,
    flags=5, skip=<optimized out>, type_class=1, undef_map=0x105e7f0) at dl-lookup.c:388
#1  0x00007f43da704fc8 in _dl_lookup_symbol_x (undef_name=0x7f43d947502f "FreePixmap", undef_map=undef_map@entry=0x105e7f0,
    ref=ref@entry=0x7ffd9f857480, symbol_scope=<optimized out>, version=0x0, type_class=type_class@entry=1, flags=5, skip_map=0x0)
    at dl-lookup.c:776
#2  0x00007f43da70b432 in _dl_fixup (l=0x105e7f0, reloc_arg=24) at dl-runtime.c:95
#3  0x00007f43da70d78e in _dl_runtime_resolve_xsavec () at ../sysdeps/x86_64/dl-trampoline.h:130
#4  0x00007f43d948a3e9 in wfbDestroyPixmap () from /nix/store/3rzm84zv58dns6iards18v8yv3h9r9qw-xorg-server-21.1.8/lib/xorg/modules/libwfb.so
#5  0x00007f43d8ecab24 in ?? ()
   from /nix/store/4qb4ff10r8y93qjz5m941wzv14k9di98-nvidia-x11-530.41.03-6.1.30-bin/lib/xorg/modules/drivers/nvidia_drv.so
#6  0x0000000000000000 in ?? ()
(gdb) Quit
```
managed to capture a backtrace
