From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mcpp update broke zeroc-ice compilation
Date: Wed, 23 Sep 2020 18:41:53 +0000
Message-ID: <98581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98581
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is. `zeroc-mcpp`, a part of the `zeroc-ice` package, no longer applies since https://github.com/NixOS/nixpkgs/pull/97345 was merged, as the patch added does not apply to ZeroC's fork of mcpp (which has a different file structure and also already contains the same changes via https://github.com/zeroc-ice/mcpp/commit/fa26938c59db44823c84f24c1c89a5c6c9b04251)

**To Reproduce**
Steps to reproduce the behavior:
1. Build `zeroc-ice` or anything that depends on it.

**Expected behavior**
No build error.

**Screenshots**
Build error:
```
applying patch /nix/store/0ksf8l5kayy8nag9rn3nbfpmbmsgy4m0-CVE-2019-14274.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/src/support.c
|+++ b/src/support.c
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
```
**Additional context**
Sounds like the versions of mcpp have diverged enough that maybe `zeroc-mcpp` should be its own package?

**Notify maintainers**

@ckauhaus

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.10, NixOS, 21.03pre244365.06b27898a45 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244459.8662a35112b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- zeroc-ice
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98581
