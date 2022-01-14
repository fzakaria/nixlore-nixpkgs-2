From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Fri, 14 Jan 2022 17:48:29 +0000
Message-ID: <154938.c1013330962@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1013330962
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I get rather the same problems, with the same programs.
```[542256.918863] git[2030187]: segfault at 40 ip 0000000000624e99 sp 00007fffffff5df0 error 4 in git[405000+25c000]
[542256.918883] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[542257.617623] git[2031218]: segfault at 40 ip 0000000000624e99 sp 00007fffffff5fc0 error 4 in git[405000+25c000]
[542257.617643] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[595516.323681] conftest[3340247]: segfault at 0 ip 00007ffff7ea4b77 sp 00007fffffffd1e8 error 4 in libc-2.33.so[7ffff7e25000+143000]
[595516.323703] Code: 00 00 00 48 39 d1 0f 82 d7 22 06 00 0f 1f 80 00 00 00 00 48 89 f8 48 83 fa 10 0f 82 fa 00 00 00 48 83 fa 20 0f 87 3f 01 00 00 <0f> 10 06 0f 10 4c 16 f0 0f 11 07 0f 11 4c 17 f0 c3 0f 1f 84 00 00
[596230.960038] conftest[3428804]: segfault at 0 ip 00007ffff7ea4b77 sp 00007fffffffc2f8 error 4 in libc-2.33.so[7ffff7e25000+143000]
[596230.960055] Code: 00 00 00 48 39 d1 0f 82 d7 22 06 00 0f 1f 80 00 00 00 00 48 89 f8 48 83 fa 10 0f 82 fa 00 00 00 48 83 fa 20 0f 87 3f 01 00 00 <0f> 10 06 0f 10 4c 16 f0 0f 11 07 0f 11 4c 17 f0 c3 0f 1f 84 00 00
[596458.712865] conftest[3560403]: segfault at 0 ip 00007ffff7ea4b77 sp 00007fffffffd538 error 4 in libc-2.33.so[7ffff7e25000+143000]
[596458.712882] Code: 00 00 00 48 39 d1 0f 82 d7 22 06 00 0f 1f 80 00 00 00 00 48 89 f8 48 83 fa 10 0f 82 fa 00 00 00 48 83 fa 20 0f 87 3f 01 00 00 <0f> 10 06 0f 10 4c 16 f0 0f 11 07 0f 11 4c 17 f0 c3 0f 1f 84 00 00
[597203.380496] conftest[3697589]: segfault at 0 ip 00007ffff7ea4b77 sp 00007fffffffc7c8 error 4 in libc-2.33.so[7ffff7e25000+143000]
[597203.380513] Code: 00 00 00 48 39 d1 0f 82 d7 22 06 00 0f 1f 80 00 00 00 00 48 89 f8 48 83 fa 10 0f 82 fa 00 00 00 48 83 fa 20 0f 87 3f 01 00 00 <0f> 10 06 0f 10 4c 16 f0 0f 11 07 0f 11 4c 17 f0 c3 0f 1f 84 00 00
[611985.006979] traps: git[2813609] general protection fault ip:4ef240 sp:7fffffff7c60 error:0 in git[405000+25c000]
[611985.341404] traps: git[2814122] general protection fault ip:4ef240 sp:7fffffff8160 error:0 in git[405000+25c000]
[611985.693819] git[2814650]: segfault at 40 ip 0000000000624809 sp 00007fffffff6f00 error 4 in git[405000+25c000]
[611985.693840] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[611986.512956] git[2815795]: segfault at 40 ip 0000000000624809 sp 00007fffffff70c0 error 4 in git[405000+25c000]
[611986.512975] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[612894.175188] traps: git[3401592] general protection fault ip:4ef360 sp:7fffffff6b50 error:0 in git[405000+25c000]
[612894.484980] traps: git[3402098] general protection fault ip:4ef360 sp:7fffffff7060 error:0 in git[405000+25c000]
[612894.980031] git[3402853]: segfault at 40 ip 0000000000624e99 sp 00007fffffff5df0 error 4 in git[405000+25c000]
[612894.980051] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[612895.829408] git[3403649]: segfault at 40 ip 0000000000624e99 sp 00007fffffff5fc0 error 4 in git[405000+25c000]
[612895.829429] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[613985.160003] testp[3888605]: segfault at 0 ip 00000000004024cc sp 00007fffffffb920 error 6 in testp[402000+9a000]
[613985.160024] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 9b 09 00 e8 ce fb ff ff 48 c7 c0 78 15 58 00 48 8b 00 <c7> 00 00 00 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 9b
[614025.801631] testnoshared[3891334]: segfault at 0 ip 00000000004024cc sp 00007fffffffb910 error 6 in testnoshared[402000+9a000]
[614025.801651] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 9b 09 00 e8 ce fb ff ff 48 c7 c0 78 15 58 00 48 8b 00 <c7> 00 00 00 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 9b
[618877.007151] traps: llc[4071863] general protection fault ip:7ffff266b71f sp:7fffffffd770 error:0 in libLLVM-13.so[7ffff201d000+36e3000]
```
