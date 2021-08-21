From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overridden haskellPackages.callPackage passes a haskellPackages that doesn't contain the added packages
Date: Sat, 21 Aug 2021 09:02:14 +0000
Message-ID: <135046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135046
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I override `haskellPackages` to add new packages, the resulting `haskellPackages.callPackage` function passes a `haskellPackages` argument that does not contain the packages I added.

### Steps To Reproduce
Steps to reproduce the behavior:

Create a file like this (`/tmp/test.nix` henceforth)
```nix
let
  pkgs = import <nixpkgs> { };
  myHaskellPackages = pkgs.haskellPackages.override {
    overrides = self: super: {
      myPackage = super.servant;
    };
  };
  fakePkgHp = pkgs.writeText "fake-derivation-hp"
    ''
    { haskellPackages } : haskellPackages.myPackage
    '';
  fakePkgDirect = pkgs.writeText "fake-derivation-direct"
    ''
    { myPackage } : myPackage
    '';
in
{
  fromHaskellPackages = myHaskellPackages.callPackage fakePkgHp {};
  direct = myHaskellPackages.callPackage fakePkgDirect {};
}
```
Open `nix repl` and load it
```
nix-repl> p = import /tmp/test.nix
```
Check that `direct` outputs a valid derivation (`servant` in this case)
```
nix-repl> p.direct                 
«derivation /nix/store/2dj9armlyad7w1y4iagqs2nqjaqznixm-servant-0.18.2.drv»
```
And that `fromHaskellPackages` fails to evaluate
```
nix-repl> p.fromHaskellPackages
error: attribute 'myPackage' missing, at /nix/store/5qc68x18dlargwdrwbm7vsgnmr8qb9vi-fake-derivation-hp:1:23
```
### Expected behavior

I would expect that, in the nix repl, `p.fromHaskellPackages` to be the same as `p.direct`.

Alternatively, that `haskellPackages` is not passed by `myHaskelllPackages.callPackage`.

What I find confusing is that `haskellPackages` is passed as argument by `myHaskellPackages.callPackage` but doesn't contain `myPackage`, whereas `myHaskellPackages.callPackage` does pass `myPackage` as argument (as expected).

### Notify maintainers

Notifying a bit randomly here, not sure who knows about this part of the codebase: @utdemir , @peti . Let me know if there is a better way to notify the relevant people, please.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-80-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(samuel): `"nixpkgs-21.05.2329.348bc5de8bc, nixos-21.05-21.05.961.1f91fd10406"`
 - nixpkgs: `/home/samuel/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: haskellPackages
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135046
