From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia_15: failures in the official test suite
Date: Thu, 29 Apr 2021 00:28:15 +0000
Message-ID: <121101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121101
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The julia_15 derivation does not pass the official julia test suite, including a number of BLAS errors where numerical results are incorrect.

This bug report is a followup to https://github.com/NixOS/nixpkgs/pull/117881 and in particular https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828835929.

**To Reproduce**
This bug seems to only manifest on certain hardware configurations. All of the results I'm presenting were run on an AWS c5.2xlarge instance running NixOS 20.09.3301.42809feaa9f (Nightingale).

Steps to reproduce the behavior:
1. `nix-build -A julia_15` in the nixpkgs repository.
2. ``` result/bin/julia --check-bounds=yes --startup-file=no --depwarn=error `result/bin/julia -e 'println(joinpath(Sys.BINDIR, Base.DATAROOTDIR, "julia/test/runtests.jl"))'` ```
3. Observe test failures.

**Expected behavior**
The test suite to pass.

**Screenshots**
n/a

**Additional context**
We know that the patched official binaries from julia upstream do not have the same test failures, so this appears to be an issue with nixpkgs version of `blas` or that the julia-custom BLAS patches are relevant and that we should be using their vendored blas in the build process.

As I proposed in https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828835929, I think we should add the test suite to run in the `julia_15` derivation and then either mark it as broken or find a fix. Of course we can mark as broken and then always find a fix later and update it.

**Notify maintainers**

@raskin @rob @garrison

other interested parties: @ninjin @7c6f434c

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3301.42809feaa9f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3301.42809feaa9f, nix-ld"`
 - channels(skainswo): `"home-manager-20.09, nixpkgs-unstable-21.05pre282548.4c87cb87a2d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: julia_15
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121101
