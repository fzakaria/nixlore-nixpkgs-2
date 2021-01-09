From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3x vs Python3xFull # overlay without effect - e.g. pytorch
Date: Sat, 09 Jan 2021 12:44:43 +0000
Message-ID: <108852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108852
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The overlay that only take effect with Python3x NOT with Python3xFull

**Additional context**
If the overlay has to be the input into the nixpkgs import/`pkgs= import ..`
- that is why self cannot be defined before hand
-- [You need to pass self = python38Full;](https://github.com/NixOS/nixpkgs/issues/108773)


---- 
fails with `python38Full` but works with `python38` (copy into a `nix repl .` of a nixpkgs checkout)
```
# self = python38Full # error: undefined variable 'python38Full' at (string):1:2
overlays = [ ( self: super: {
            python38Full = super.python38Full.override {
            #python38 = super.python38.override {
              packageOverrides = python-self: python-super: {
                pytorch = python-super.pytorch-bin.overrideAttrs (oldAttrs: {
                  pname = "pytorch_bin";
                });
              };
            };
          }) ]
pkgs= import (fetchTarball https://github.com/nixos/nixpkgs/archive/nixpkgs-unstable.tar.gz)  { inherit overlays; } 
# "rev": "502845c3e31ef3de0e424f3fcb09217df2ce6df6"
pkgs.python38Packages.pytorch.pname

```


**Expected behavior**
- overlay should work for python3xFull as good as for python3x



**Notify maintainers**
@teh 
@thoughtpolice 
@tscholak 
@FRidh 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.15, NixOS, 20.09.2344.a3a3dda3bac (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2344.a3a3dda3bac"`
 - channels(usr): `"nixos-20.09.2152.e34208e1003"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```


Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- python38
- python38Full
- pytorch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108852
