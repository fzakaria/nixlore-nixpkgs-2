From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 06 Sep 2022 07:03:23 +0000
Message-ID: <165188.c1237739243@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1237739243
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't understand is why the function is missing or what shared library
> should be included to fix this issue. I've done a symbol lookup in all the
> shared libraries in my system in /nix/store and didn't find it. (Although,
> it's quite possible I did this search wrong though since I haven't done it
> before.)

I don't think the `FreePixmap` symbol is missing, I see it in my Xorg binary. Do you too, @GoogleBot42?

    $ realpath $(which Xorg)
    /nix/store/iyi77fax8ncm7irap9hllm7hx0sz829s-xorg-server-1.20.14/bin/Xorg
    $ readelf --dyn-syms /nix/store/iyi77fax8ncm7irap9hllm7hx0sz829s-xorg-server-1.20.14/bin/Xorg | grep 'FUNC' | grep -i FreePixmap
      1336: 0000000000460060    27 FUNC    GLOBAL DEFAULT   16 FreePixmap

I'm also able to reproduce the issue. Here's a backtrace with debugging info:

    #0  do_lookup_x (undef_name=undef_name@entry=0x7f50c47e10bf "FreePixmap", new_hash=new_hash@entry=2264612598,
        old_hash=old_hash@entry=0x7fff7a497820, ref=0x7f50c47defc0, result=result@entry=0x7fff7a497830,
        scope=<optimized out>, i=0, version=0x0, flags=5, skip=0x0, type_class=<optimized out>, undef_map=0x16f2040)
        at dl-lookup.c:403
    #1  0x00007f50c58cce51 in _dl_lookup_symbol_x (undef_name=0x7f50c47e10bf "FreePixmap",
        undef_map=undef_map@entry=0x16f2040, ref=ref@entry=0x7fff7a4978c0, symbol_scope=0x16f23b0, version=0x0,
        type_class=type_class@entry=1, flags=5, skip_map=0x0) at dl-lookup.c:860
    #2  0x00007f50c58d3873 in _dl_fixup (l=0x16f2040, reloc_arg=24) at dl-runtime.c:95
    #3  0x00007f50c58d641e in _dl_runtime_resolve_xsavec () at ../sysdeps/x86_64/dl-trampoline.h:126
    #4  0x00007f50c47f5ec9 in wfbDestroyPixmap ()
       from /nix/store/iyi77fax8ncm7irap9hllm7hx0sz829s-xorg-server-1.20.14/lib/xorg/modules/libwfb.so
    #5  0x00007f50c427f404 in ?? ()
       from /nix/store/an7qyyisgc57wl87by94f45wbnp7v36w-nvidia-x11-515.65.01-5.19.3-bin/lib/xorg/modules/drivers/nvidia_drv.so
    #6  0x0000000000000000 in ?? ()

For the record, I'm using glibc-2.35, and the segfault is on line 404 of dl-lookup.c: https://github.com/bminor/glibc/blob/glibc-2.35/elf/dl-lookup.c#L404

    (gdb) l
    398	      Elf_Symndx symidx;
    399	      int num_versions = 0;
    400	      const ElfW(Sym) *versioned_sym = NULL;
    401
    402	      /* The tables for this map.  */
    403	      const ElfW(Sym) *symtab = (const void *) D_PTR (map, l_info[DT_SYMTAB]);
    404	      const char *strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
    405
    406	      const ElfW(Sym) *sym;
    407	      const ElfW(Addr) *bitmask = map->l_gnu_bitmask;

I don't know enough about how symbol lookups like this are supposed to work, but it looks like glibc is searching through all the loaded objects (not sure if that's the right word, the code is looping over a list of "maps" inside a list of "scopes") doing a search for the `FreePixmap` symbol ([this page] explains how the result of that search is cached). I am pretty sure that this search is *not* supposed to segfault: it should either find, cache, and call that function, or it [should print out] something like "symbol lookup error: ./lib2.so: undefined symbol: callback" (and I think crash as well, I'm not sure what `_dl_signal_cexception` does).

The segfault on line 404 of dl-lookup.c is happening because `D_PRT (map, l_info[DT_SYMTAB])` (which I believe is equivalent to `map->l_info[6].d_un`) tries to access some unreadable memory address. Other scopes and other maps are fine:

Bad example (the one that is causing the segfault):

    (gdb) print((scope + 0)->r_list[0]->l_real->l_name)
    $91 = 0x7f50c58fa848 ""
    (gdb) print((scope + 0)->r_list[0]->l_real->l_info[6].d_un)
    Cannot access memory at address 0x62be78

Whereas the next entry in the list looks like a legit shared library:

    (gdb) print((scope + 0)->r_list[1]->l_real->l_name)
    $93 = 0x7f50c58c11c0 "/nix/store/nwah4gjvb07qzp33xsqc88fnzz7bmxdm-dbus-1.14.0-lib/lib/libdbus-1.so.3"
    (gdb) print((scope + 0)->r_list[1]->l_real->l_info[6].d_un)
    $95 = {d_val = 139984888047760, d_ptr = 139984888047760}

So it sort of feels to me like this first entry is corrupted, which maybe could be explained by a bug or incompatibility between the nvidia x11 module and the Xorg server I'm running? :shrug:, I am quite out of my depth.

[this page]: http://dustin.schultz.io/how-is-glibc-loaded-at-runtime.html
[should print out]: https://github.com/bminor/glibc/blob/glibc-2.35/elf/dl-lookup.c#L881
