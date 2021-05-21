From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib segfaults on Darwin when displaying a plot
Date: Fri, 21 May 2021 20:58:21 +0000
Message-ID: <123925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123925
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Matplotlib segfaults on Darwin when displaying a plot.

**To Reproduce**

Steps to reproduce the behavior:

1. Create a `flake.nix` file:
```nix
{
  description = "Python environnement";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils }: (utils.lib.eachSystem [ "x86_64-darwin" ] (system: rec {

    packages = {
      pythonEnv = nixpkgs.legacyPackages.${system}.python3.withPackages (ps: with ps; [
        matplotlib
      ]);
    };

    defaultPackage = packages.pythonEnv; 
    devShell = packages.pythonEnv.env;
  })
  );
}
```
2. Install a Python environment in the profile:
```sh
$ nix profile install 
```
3. Try to make a plot in Matplotlib:
```Python console
$ python3
Python 3.8.5 (default, Jul 31 2020, 13:38:38) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import matplotlib.pyplot as plt
>>> plt.plot([1,2,3],[1,2,3])
[<matplotlib.lines.Line2D object at 0x117c5cbb0>]
>>> plt.show()
zsh: segmentation fault  python3
```
**Expected behavior**

A plot should be displayed.

**Notify maintainers**

@lovek323 @veprbl

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(smaret): `"nixpkgs-21.03pre252431.4f3475b113c"`
 - nixpkgs: `/Users/smaret/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123925
