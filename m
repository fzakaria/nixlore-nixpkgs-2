From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 30 Oct 2021 09:57:38 +0000
Message-ID: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`make -jN -lN` in stdenv is a very blunt instrument. it works well when max-jobs=1, but as nix-level paralellism increases it becomes increasingly deficient. starting from a low-load situation we start max-jobs * N compilers, loadavg goes through the roof, the `-lN` load limit kicks in and inhibits new compilers starting until loadavg has fallen below N—at which point all make instances spawn a lot of new compilers and loadavg goes through the roof again. this oscillation leaves the system underutilized in low phases and overcommitted in high phases.

testing the current stdenv against a jobserver with 26 tokens on a 12C/24T machine shows that parallel builds of llvm_{8..11} run about 7% faster (35:52min for stdenv, 33:30min with jobserver), a larger build of llvm{5..13} is about about 11% faster (1:27h for stdenv, 1:17h with jobserver). (<del>removing the `-l` from stdenv also improves utilization but is less efficient. preliminary testing here shows that `-l${1.5 * N}` may be a good alternative to `-lN` as used currently, #141266 could be a good vector to go for that instead of this whole mess.</del> [more testing says that `-l2N` would be a minimum to get better utilization, but so far every `-l` setting we've tried has produced *some* underutilization except excessive large numbers like 6N or higher])

nothing in here should be regarded as a final suggestion in any way, it's more of a "hey look, this might just work". as such it's extremely rough around the edges, eg to use the jobserver the experimenter currently has to bring a `/jobserver` fifo filled with tokens into the nix sandbox:
```sh
nix-build -E 'with import ./. {}; pkgs.callPackage ./pkgs/os-specific/linux/nixos-jobserver {}'
touch /tmp/jobserver
sudo ./result -t 24 -g nixbld /tmp/jobserver&
nix build --extra-sandbox-paths "/jobserver=/tmp/jobserver" #...
```
is this something worth pursuing? a 10% speedup for hydra does seem tempting

todos before this is more generally usable:
 - [x] re-add $NIX_BUILD_CORES support (ioctl on the jobserver fd should do it)
 - [x] maybe port from cuse to fuse to not require root for everything (mmap problems may be solved by reporting jobserver file size as 0 at all times, needs testing)
 - [x] usability of tools (error messages, runtime configuration, etc)
 - [x] add support for other build systems (cargo can honor MAKEFLAGS, maybe others too)
 - [x] nixos module
 - [x] make configurable which env var(s) jscall adds jobserver information to
 - [ ] metrics?
 - [ ] \<your suggestion here\>

cc @vcunat @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143820
base-commit: b60831abeec52ad58bb3678e89b419303d0eb82d
