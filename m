From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aarch64 bootstrap tools segfault on AWS machine
Date: Mon, 23 Nov 2020 22:58:06 +0000
Message-ID: <104718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104718
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building everything from scratch fails because the bootstrap bash *immediately* segfaults.

**To Reproduce**
Steps to reproduce the behavior:
0. Check out 20.09 nixpkgs on non-Nixos AWS aarch64 VM (we used RHEL 7)
1. Cause a mass rebuild (change stdenv) or or change subsitutors
2. build stdenv
3. Watch failure occur in the very first steps

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
- Even if I do `gdb ...bash` then `start` it segfaults. the dynamic loader suceeds, so it's not a dll. (and I think it would have made it a few instructions in that case?) Perhaps the initial segment mapping or other pre-start thing that is messed up?
- One idea on `#nixos-aarch64` was that there might be 32-bit code our build farm can deal with but the amazon 64-bit only CPUs cannot? But the consensus was that would result in an "illegal instruction" fault, not segmentation fault.
- `2d36eac7801824d5b6d7cc43958b9733e5901109` seems to be the first bump of the bootstrap tools where this issue occurs, but I can keep on bisecting to see if it's the way the bootstrap tools are patched rather than the bootstrap tools in the tarball that is to be blamed.

**Notify maintainers**

**Metadata**
Nix on RHEL 7 on an Aarch64 amazon instance.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104718
