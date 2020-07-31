From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Frama-c: No Why3 provers detected
Date: Fri, 31 Jul 2020 14:37:18 +0000
Message-ID: <94344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94344
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Frama-c does not detect why3 and alt-ergo.

**To Reproduce**
Steps to reproduce the behavior:
1. I use the following for `nix-shell`:
```nix
with import <nixpkgs> {};
let
  unstable = import (fetchzip {
    # nixpkgs master from a few minutes ago
    url = https://github.com/NixOS/nixpkgs/archive/d2ba5e2642a2542586176921327586500073670c.zip;
    sha256 = "0q7rswis33g56ppakb2hh7mf5ykc8lhgvcf5m12xs0nxqi2qbwxq";
  }) {};
in 
  stdenv.mkDerivation {
    name = "frama-c-env";
  
    buildInputs = with unstable; [
      framac
      why3
      alt-ergo
    ];
  }
```It uses nixpkgs from master because just today Why3 was updated so frama-c can recognize it (#94258).

2. `nix-shell frama-c.nix`

3. `frama-c -wp-detect` prints `[wp] No Why3 provers detected`.

**Expected behavior**
Something along the lines of: `[wp] Detected: why3, alt-ergo.`

**Screenshots**
N.a.

**Additional context**
I've also tried:

1. `why3 config --detect`. Why3 seems to detect alt-ergo (and the z3 I installed outside nix-shell, somehow), but even then frama-c does not detect any provers.
2. Running wp on a program does not work either (also after executing `why3 config --detect`). `frama-c -wp -wp-rte -wp-prover alt-ergo swap.c` prints:
```
[nix-shell:~]$ frama-c -wp -wp-rte -wp-prover alt-ergo swap.c
[kernel] Parsing swap.c (with preprocessing)
[rte] annotating function swap
[wp] User Error: Prover 'alt-ergo' not found in why3.conf
[wp] Goal typed_swap_ensures_A : not tried
[wp] Goal typed_swap_ensures_B : not tried
[wp] Goal typed_swap_assert_rte_mem_access : not tried
[wp] Goal typed_swap_assert_rte_mem_access_2 : not tried
[wp] Goal typed_swap_assert_rte_mem_access_3 : not tried
[wp] Goal typed_swap_assert_rte_mem_access_4 : not tried
[wp] Goal typed_swap_assigns_part1 : not tried
[wp] Goal typed_swap_assigns_part2 : not tried
[wp] User Error: Deferred error message was emitted during execution. See above messages for more information.
[kernel] Plug-in wp aborted: invalid user input.
```
Apologies if I missed a crucial install step. I am quite a noob with both nix and frama-c.

**Notify maintainers**

@yrashk, @vbgl

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
bobe@bobe-ThinkPad-P50:~
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bb86na3vgyvj9cn30j7vsxj9s3dm6xl2-nix-info
copying path '/nix/store/bb86na3vgyvj9cn30j7vsxj9s3dm6xl2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-42-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(bobe): `"home-manager, nixpkgs-20.09pre236138.970b2b853d4"`
 - nixpkgs: `/home/bobe/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: framac
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94344
