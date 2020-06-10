From: "sylvainf911" <sylvainf911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra-unstable has compilation errors in 20.03 (no matching function for call to 'MyArgs::mkFlag()')
Date: Wed, 10 Jun 2020 18:25:13 +0000
Message-ID: <90079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90079
X-GitHub-Login: sylvainf911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The derivation `hydra-unstable` on NixOS 20.03 does not build anymore. The error is:
```
hydra-eval-jobs.cc:38:16: error: no matching function for call to 'MyArgs::mkFlag()'
   38 |         mkFlag()
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/70717a337f7ae4e486ba71a500367cad697e5f09.tar.gz -E '(import <nixpkgs> {}).hydra-unstable'

**Expected behavior**

The package build without error.

**Additional context**

The commit 68ab8cf78bce71a1890f28ace487230e3364ae58 has the mention `hydra-unstable: 2020-04-07 -> 2020-04-16`. But I have updated my system since and the recompilation of `hydra-unstable` worked. So I presume it is a dependency that is broken?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2059.05a32d8e771"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - hydra-unstable
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90079
