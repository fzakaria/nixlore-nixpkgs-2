From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Sat, 07 May 2022 05:00:35 +0000
Message-ID: <166957.c1120134838@nixpkgs.nixlore.dev>
In-Reply-To: <166957@nixpkgs.nixlore.dev>
References: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957#issuecomment-1120134838
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue went away for me, but only for `x86_64-unknown-linux-gnu` targets, for embedded targets (`thumbv7em-none-eabi`) rustc still has this message.

```text
/home/alex/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rustc: /nix/store/ilfqlmd6npxh3zaszdj7dj7zy6w96gmi-zlib-1.2.12/lib/libz.so.1: no version information available (required by /home/alex/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/lib/libLLVM-14-rust-1.60.0-stable.so)
```

```console
$ readelf -d /nix/store/ilfqlmd6npxh3zaszdj7dj7zy6w96gmi-zlib-1.2.12/lib/libz.so.1         

Dynamic section at offset 0x16bd0 contains 28 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/hbvq1160w7k0k0cfpmpd1hn3gf6apika-glibc-2.34-115/lib]
 0x000000000000000c (INIT)               0x3000
 0x000000000000000d (FINI)               0xfd00
 0x0000000000000019 (INIT_ARRAY)         0x17a70
 0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x17a78
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x200
 0x000000006ffffef5 (GNU_HASH)           0x588
 0x0000000000000005 (STRTAB)             0x1510
 0x0000000000000006 (SYMTAB)             0x940
 0x000000000000000a (STRSZ)              1746 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000003 (PLTGOT)             0x17dd0
 0x0000000000000002 (PLTRELSZ)           1320 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x20a8
 0x0000000000000007 (RELA)               0x1d30
 0x0000000000000008 (RELASZ)             888 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x1ce0
 0x000000006fffffff (VERNEEDNUM)         1
 0x000000006ffffff0 (VERSYM)             0x1be2
 0x000000006ffffff9 (RELACOUNT)          28
 0x0000000000000000 (NULL)               0x0
 ```
 
 Missing SONAME.
 
Any got ideas?
