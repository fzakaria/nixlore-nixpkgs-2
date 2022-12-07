From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tracking issue: by default packages aren't built with -fpie/ASLR support
Date: Wed, 07 Dec 2022 20:33:37 +0000
Message-ID: <205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205031
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] enable pie by default for llvm (has been set since LLVM 15 which [enabled this by default](https://github.com/llvm/llvm-project/commit/3c4ed02698afec021c6bca80740d1e58e3ee019e))
- [x] enable pie by default for gcc #439314
- [x] enable pie by default for go #442965
  - [x] followup to restrict this based on GOARCH due to failures #449995
- [x] remove obsolete pie hardening flag from cc-wrapper, bintools-wrapper #442510 
- [x] treewide removal of pie flag usage #449771

Left static-pie by default in pkgsStatic as followup work so we can actually land this.
  
# Description

fpie should result in almost no performance decrease on x64 and makes some attacks harder, although it is possible to bypass.

We should enable it by default if this is feasible without breaking package builds.

Raising this issue to track this as there was no tracking issue and the last PR attempting this stalled #104091.

Inlining motivation from @TredwellGit's PR:

https://blog.fpmurphy.com/2008/06/position-independent-executables.html

    PIE is an address space randomization technique that compiles & links executables to be position independent, i.e. machine instruction code that executes properly regardless of where in memory it actually resides. When combined with a kernel that can recognize it is loading a PIE binary, the kernel loads it into a random address instead of the traditional fixed address locations.

https://fedoraproject.org/wiki/Security_Features_Matrix#Address_Space_Layout_Randomization_.28ASLR.29

    This makes memory addresses harder to predict when an attacker is attempting a memory-corruption exploit.
    To make ASLR effective all segments must be randomized. Leaving the text segment loading address non-randomized reduces the protection provided by the ASLR since the attackers can use ret2text attacks. The loading address of the text segment in a binary can be randomized by building the binary as PIE (Position Independent Executable).

https://fedoraproject.org/wiki/Changes/Harden_All_Packages#Detailed_Harden_Flags_Description

    Copy relocations support in GCC 5 and binutils 2.26 makes the performance [decrease] on x86_64 of PIE literally zero for many programs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205031
