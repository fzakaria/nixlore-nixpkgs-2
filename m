From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Fri, 14 Jan 2022 16:41:19 +0000
Message-ID: <154938.c1013282393@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1013282393
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a machine that is constantly building software from source since it's involved in a CI system. Thousands of packages are compiled from source per day. In this system, I get kernel messages from software core dumping quite often. Usually the culprits are:

- llvm
- git
- llc
- conftest

The finding that `llvm` and `git` are common coredumps seems similar to what https://github.com/NixOS/nixpkgs/issues/154938 is experiencing.

I get kernel logs like this:
```
[11889.602007] Pid 59374(llvm-as) over core_pipe_limit
[11889.602015] Skipping core dump
[11889.602392] Pid 59394(llvm-as) over core_pipe_limit
[11889.602400] Skipping core dump
[11889.612974] Pid 59410(llvm-as) over core_pipe_limit
[11889.612976] Skipping core dump
[11889.613251] Pid 59424(llvm-as) over core_pipe_limit
[11889.613253] Skipping core dump
[11889.613423] Pid 59411(llvm-as) over core_pipe_limit
[11889.613425] Skipping core dump
[11889.613860] Pid 59439(llvm-as) over core_pipe_limit
[11889.613862] Skipping core dump
[12253.799379] testp[3780749]: segfault at 0 ip 00000000004024cc sp 00007fffffffb900 error 6 in testp[402000+9a000]
[12253.799385] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 9b 09 00 e8 ce fb ff ff 48 c7 c0 78 15 58 00 48 8b 00 <c7> 00 00 00 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 9b
[12263.034186] testnoshared[3784595]: segfault at 0 ip 00000000004024cc sp 00007fffffffb8f0 error 6 in testnoshared[402000+99000]
[12263.034192] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 8b 09 00 e8 ce fb ff ff 48 c7 c0 78 05 58 00 48 8b 00 <c7> 00 00 00 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 8b
[12651.708095] traps: git[38527] general protection fault ip:4f05c0 sp:7fffffff7d50 error:0 in git[405000+25f000]
[12651.832997] traps: git[40011] general protection fault ip:4f05c0 sp:7fffffff8260 error:0 in git[405000+25f000]
[12651.943504] git[41375]: segfault at 40 ip 0000000000628021 sp 00007fffffff6ed0 error 4 in git[405000+25f000]
[12651.943518] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12652.128102] git[43785]: segfault at 40 ip 0000000000628021 sp 00007fffffff71c0 error 4 in git[405000+25f000]
[12652.128118] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12685.185395] traps: git[450356] general protection fault ip:4f06e0 sp:7fffffff6c40 error:0 in git[405000+260000]
[12685.338243] traps: git[452360] general protection fault ip:4f06e0 sp:7fffffff7160 error:0 in git[405000+260000]
[12685.461508] git[454058]: segfault at 40 ip 0000000000628621 sp 00007fffffff5dc0 error 4 in git[405000+260000]
[12685.461525] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12685.758661] git[458255]: segfault at 40 ip 0000000000628621 sp 00007fffffff60c0 error 4 in git[405000+260000]
[12685.758678] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[13006.405920] traps: python3.9[1060725] general protection fault ip:7ffff6ed2f52 sp:7fffffffb038 error:0
```
```
[12253.799385] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 9b 09 00 e8 ce fb ff ff 48 c7 c0 78 15 58 00 48 8b 00 <c7> 00 00 0
0 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 9b
[12263.034186] testnoshared[3784595]: segfault at 0 ip 00000000004024cc sp 00007fffffffb8f0 error 6 in testnoshared[402000+99000]
[12263.034192] Code: 01 74 0b 83 7d fc 02 74 2c e9 24 01 00 00 83 7d f8 00 74 0c 48 8d 3d a4 8b 09 00 e8 ce fb ff ff 48 c7 c0 78 05 58 00 48 8b 00 <c7> 00 00 00 00 00 e9 1a 01 00 00 83 7d f8 00 74 0c 48 8d 3d 94 8b
[12651.708095] traps: git[38527] general protection fault ip:4f05c0 sp:7fffffff7d50 error:0 in git[405000+25f000]
[12651.832997] traps: git[40011] general protection fault ip:4f05c0 sp:7fffffff8260 error:0 in git[405000+25f000]
[12651.943504] git[41375]: segfault at 40 ip 0000000000628021 sp 00007fffffff6ed0 error 4 in git[405000+25f000]
[12651.943518] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12652.128102] git[43785]: segfault at 40 ip 0000000000628021 sp 00007fffffff71c0 error 4 in git[405000+25f000]
[12652.128118] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12685.185395] traps: git[450356] general protection fault ip:4f06e0 sp:7fffffff6c40 error:0 in git[405000+260000]
[12685.338243] traps: git[452360] general protection fault ip:4f06e0 sp:7fffffff7160 error:0 in git[405000+260000]
[12685.461508] git[454058]: segfault at 40 ip 0000000000628621 sp 00007fffffff5dc0 error 4 in git[405000+260000]
[12685.461525] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[12685.758661] git[458255]: segfault at 40 ip 0000000000628621 sp 00007fffffff60c0 error 4 in git[405000+260000]
[12685.758678] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 da f4 ff ff 39 5c 24 10 0f 84 88 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[13006.405920] traps: python3.9[1060725] general protection fault ip:7ffff6ed2f52 sp:7fffffffb038 error:0
```
```
[118468.656457] nix[212955]: segfault at 680 ip 0000000000000680 sp 00007ffc26624be8 error 14 in nix[400000+2ab000]
[118468.656464] Code: Unable to access opcode bytes at RIP 0x656.
[118468.656566] nix[212954]: segfault at 680 ip 0000000000000680 sp 00007ffc78c503b8 error 14 in nix[400000+2ab000]
[118468.656573] Code: Unable to access opcode bytes at RIP 0x656.
[118476.190301] nix[215208]: segfault at 680 ip 0000000000000680 sp 00007ffea7c437c8 error 14 in nix[400000+2ab000]
[118476.190308] Code: Unable to access opcode bytes at RIP 0x656.
[118476.190941] nix[215209]: segfault at 680 ip 0000000000000680 sp 00007ffca133b0a8 error 14 in nix[400000+2ab000]
[118476.190948] Code: Unable to access opcode bytes at RIP 0x656.
[118492.827152] nix[215809]: segfault at 680 ip 0000000000000680 sp 00007ffc4f7e2298 error 14 in nix[400000+2ab000]
[118492.827158] Code: Unable to access opcode bytes at RIP 0x656.
[118492.827518] nix[215810]: segfault at 680 ip 0000000000000680 sp 00007ffd6af1c1d8 error 14 in nix[400000+2ab000]
[118492.827526] Code: Unable to access opcode bytes at RIP 0x656.
[118521.857356] nix[217072]: segfault at 680 ip 0000000000000680 sp 00007ffde7f85d38 error 14
[118521.857356] nix[217071]: segfault at 680 ip 0000000000000680 sp 00007ffcb593eb68 error 14
[118521.857360]  in nix[400000+2ab000]
[118521.857360]  in nix[400000+2ab000]

[118521.857364] Code: Unable to access opcode bytes at RIP 0x656.
[118521.857364] Code: Unable to access opcode bytes at RIP 0x656.
[118617.489669] nix[223531]: segfault at 680 ip 0000000000000680 sp 00007ffc17b9ca28 error 14 in nix[400000+2ab000]
[118617.489683] Code: Unable to access opcode bytes at RIP 0x656.
[118617.490045] nix[223532]: segfault at 680 ip 0000000000000680 sp 00007fff745852c8 error 14 in nix[400000+2ab000]
[118617.490052] Code: Unable to access opcode bytes at RIP 0x656.
[122955.410446] nix[347788]: segfault at 0 ip 0000000000578c5b sp 00007ffe520f82e0 error 4 in nix[400000+2ab000]
[122955.410453] Code: 8b 95 48 fc ff ff 0f 84 1d 0b 00 00 49 8b 40 10 48 8d 0d 9c 07 0d 00 ba 04 00 00 00 4c 89 95 48 fc ff ff 4c 89 8d 78 fc ff ff <4c> 8b 20 48 8b 70 08 4c 89 e7 48 89 b5 a8 fc ff ff e8 2f 80 fe ff
[122962.835508] nix[348592]: segfault at 0 ip 0000000000578c5b sp 00007ffc11477c10 error 4 in nix[400000+2ab000]
[122962.835515] Code: 8b 95 48 fc ff ff 0f 84 1d 0b 00 00 49 8b 40 10 48 8d 0d 9c 07 0d 00 ba 04 00 00 00 4c 89 95 48 fc ff ff 4c 89 8d 78 fc ff ff <4c> 8b 20 48 8b 70 08 4c 89 e7 48 89 b5 a8 fc ff ff e8 2f 80 fe ff
```
