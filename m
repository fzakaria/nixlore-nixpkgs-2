From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.tokenizers fails to build, possibly since the last rustc update?
Date: Tue, 04 Aug 2020 21:38:01 +0000
Message-ID: <94682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94682
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`python38Packages.tokenizers`, which is depended on by `python38Packages.transformers`, has been failing to build on both Linux and macOS since [build 123843520](https://hydra.nixos.org/build/123843520) / [scmdiff](https://hydra.nixos.org/api/scmdiff?rev2=377324ca6d05eaf76788ff95f17bcb6895bdcf10&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev1=0260f04fe257f56b7221dccc427dc104de1e6d77), perhaps since `rustc` was updated in 1f9cd4cf0a9eb66da7a777d8de2cfdacb795d57d. 

[Logs](https://hydra.nixos.org/build/124185230/nixlog/2) of a contemporary build attempt indicate that the immediate problem is that the current version of tokenizers depends on a vendored copy of v0.10.0 of the parking_lot crate, via its cargoDeps dependency. 

Further research suggests that the `asm!` -> `llvm_asm!` issue reported in the logs was fixed in Amanieu/parking_lot#223 which it looks like is included in v0.10.1 and successors. 

As a result, I *think* that someone just needs to refresh tokenizers' `cargoDeps` (possibly by way of simply updating the package) or, failing that, to try to get it to build with an older version of `rustPlatform`. 

(That said, I have yet to test these changes myself, so I don't know if they are truly enough or if additional modifications are required.)

**To Reproduce**
```
nix -L build nixpkgs#python38Packages.tokenizers
```

**Expected behavior**
The build should succeed.

**Notify maintainers**
@danieldk

(also /cc @alyssais (since this looks like an interaction with `rustc` and since there is a commit linked to above updating `rustc` in the scmdiff from the last successful build to the first failing build, per hydra.)

**Metadata**
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20200714_832e111`
 - channels(...): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/Users/.../.nix-defexpr/channels/nixpkgs`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python38Packages.tokenizers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94682
