From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overridding arguments to cudnn is difficult
Date: Thu, 18 Mar 2021 00:32:38 +0000
Message-ID: <116691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116691
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The way the CUDNN packages are defined makes it difficult to override any of the values.  This is due to the slightly weird interaction between how CUDNN uses `callPackages` and `callPackage`.

For instance, even though the CUDNN derivations take `fetchurl` as an argument, you can't override `fetchurl` in the CUDNN derivation:
```console
$ nix-build -E 'with import ./. {}; cudnn_cudatoolkit_11_2.override { fetchurl = fetchurl; }'
error: anonymous function at pkgs/development/libraries/science/math/cudnn/default.nix:1:1 called with unexpected argument 'fetchurl', at lib/customisation.nix:170:63
```
The above is run on commit e3c1c3b.

I explain why this happens, give a workaround, and suggest a fix in this comment: https://github.com/NixOS/nixpkgs/pull/115768#issuecomment-796397428

**Notify maintainers**

@mdaiter

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - cudnn
  - cudnnPackages
  - cudnn_cudatoolkit_11
  - cudnn_cudatoolkit_11_2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116691
