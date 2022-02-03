From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When using `python.withPackages` overrides are lost.
Date: Thu, 03 Feb 2022 08:56:04 +0000
Message-ID: <157958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157958
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We override and and patch some python libraries and bundle those using `withPackages`.
After using `withPackages` the patched version is not part of the `pkgs` set anymore.

### Steps To Reproduce
Create `my-python.nix`
```
{ pkgs ? import <nixpkgs> { } }:
let
  myPython = pkgs.python38.override {
    packageOverrides = self: super: {
      myMatplotlib = super.matplotlib;
    };
  };
in
{
  python = myPython;
  pythonW = myPython.withPackages (p: [ p.myMatplotlib ]);
}
```
and try to instantiate `myMatplotlib` of `python` and `pythonW`.

`python.pkgs.myMatplotlib` works:
```
$ nix-instantiate -A python.pkgs.myMatplotlib my-python.nix
/nix/store/6z9d2yz98wrh64zkxzaapyyidkcc0gdf-python3.8-matplotlib-3.5.1.drv
```
but `pythonW.pkgs.myMatplotlib` does not, which seems to be a bug:
```
$ nix-instantiate -A pythonW.pkgs.myMatplotlib my-python.nix
error: attribute 'myMatplotlib' in selection path 'pythonW.pkgs.myMatplotlib' not found
```
@fridh you seem to have touche `withPackages` last
```
$ git blame pkgs/development/interpreters/python/default.nix | grep 'withPackages ='
efbe87f3ef76 (Frederik Rietdijk    2018-12-31 13:59:20 +0100 105)         withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages;};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157958
