From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmd keeps references to boostrap compiler
Date: Sun, 31 Jan 2021 15:18:46 +0000
Message-ID: <111475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111475
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dmd keeps references to boostrap compiler.

**To Reproduce**
Steps to reproduce the behavior:
```
nix why-depends /nix/store/cszm7imfhkvah8s6x754c5lfgf960572-dmd-2.091.1 /nix/store/6xpk7sj3r3fgk5jbz1xks7dq46mizwh6-dmd-bootstrap-2.090.1
/nix/store/cszm7imfhkvah8s6x754c5lfgf960572-dmd-2.091.1
╚═══bin/.dmd-wrapped: …pRuntime_DigitalMars./nix/store/6xpk7sj3r3fgk5jbz1xks7dq46mizwh6-dmd-bootstrap-2.090.1/bin/../sr…
    => /nix/store/6xpk7sj3r3fgk5jbz1xks7dq46mizwh6-dmd-bootstrap-2.090.1
```

**Expected behavior**
dmd has no references to boostrap compiler


**Notify maintainers**
@lionello @ThomasMader 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 20.09.2538.0cfd08f4881 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-unstable-21.03pre265961.891f607d530, nixos-20.09.2538.0cfd08f4881, nixos-hardware"`
 - channels(symphorien): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dmd
# a list of nixos modules affected by the problem
module:
```


Note: to  prevent future regressions, it would be nice to add `disallowedReferences` to the derivation (https://nixos.org/manual/nix/stable/#sec-advanced-attributes)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111475
