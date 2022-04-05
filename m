From: "marcgalois" <marcgalois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Tue, 05 Apr 2022 18:02:05 +0000
Message-ID: <166957.c1089126823@nixpkgs.nixlore.dev>
In-Reply-To: <166957@nixpkgs.nixlore.dev>
References: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957#issuecomment-1089126823
X-GitHub-Login: marcgalois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that the latest version of zlib lacks the `SONAME`, `VERDEF`, and `VERDEFNUM` metadata.

```
$ readelf -d /nix/store/ds491f6b5pdk3xxnc2w103asyz1y4cfc-zlib-1.2.11/lib/libz.so.1                                  Mon 04 Apr 2022 05:29:42 PM EDT

Dynamic section at offset 0x1ac30 contains 31 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000000e (SONAME)             Library soname: [libz.so.1]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/jsp3h3wpzc842j0rz61m5ly71ak6qgdn-glibc-2.32-54/lib]
 0x000000000000000c (INIT)               0x3000
 0x000000000000000d (FINI)               0x13cec
 0x0000000000000019 (INIT_ARRAY)         0x1bad0
 0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x1bad8
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x200
 0x000000006ffffef5 (GNU_HASH)           0x570
 0x0000000000000005 (STRTAB)             0x1450
 0x0000000000000006 (SYMTAB)             0x910
 0x000000000000000a (STRSZ)              1670 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000003 (PLTGOT)             0x1be60
 0x0000000000000002 (PLTRELSZ)           1080 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x2100
 0x0000000000000007 (RELA)               0x1e00
 0x0000000000000008 (RELASZ)             768 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000006ffffffc (VERDEF)             0x1bc8
 0x000000006ffffffd (VERDEFNUM)          14
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x1db0
 0x000000006fffffff (VERNEEDNUM)         1
 0x000000006ffffff0 (VERSYM)             0x1ad6
 0x000000006ffffff9 (RELACOUNT)          28
 0x0000000000000000 (NULL)               0x0

$ readelf -d /nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib/libz.so.1                         Tue 05 Apr 2022 01:58:13 PM EDT

Dynamic section at offset 0x16bd0 contains 28 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib]
 0x000000000000000c (INIT)               0x3000
 0x000000000000000d (FINI)               0xfd00
 0x0000000000000019 (INIT_ARRAY)         0x17a70
 0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x17a78
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x200
 0x000000006ffffef5 (GNU_HASH)           0x590
 0x0000000000000005 (STRTAB)             0x1550
 0x0000000000000006 (SYMTAB)             0x950
 0x000000000000000a (STRSZ)              1752 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000003 (PLTGOT)             0x17dd0
 0x0000000000000002 (PLTRELSZ)           1320 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x20f0
 0x0000000000000007 (RELA)               0x1d78
 0x0000000000000008 (RELASZ)             888 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x1d28
 0x000000006fffffff (VERNEEDNUM)         1
 0x000000006ffffff0 (VERSYM)             0x1c28
 0x000000006ffffff9 (RELACOUNT)          28
 0x0000000000000000 (NULL)               0x0
```
