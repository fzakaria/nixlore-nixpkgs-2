From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkShell should output a file with all buildInputs listed.
Date: Tue, 11 Aug 2020 15:49:04 +0000
Message-ID: <95191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95191
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Cannot determine runtime closure for mkShell buildInputs

Many developers use **mkShell** to describe their development environment for their project.
Let's consider a simple example:
```nix
let nixpkgs = import <nixpkgs> {};
in
with nixpkgs;
with stdenv;
with stdenv.lib;
mkShell {
  name = "example-shell";
  buildInputs = [chromium];
}
```
This works great; except when one wants to **cache**; the _buildInputs_ to a NixStore -- such as Cachix -- for other developers to make use of.

> A real world example is that our _shell.nix_ uses a very old NodeJS derivation which is no longer cached on https://cache.nixos.org

Currently, the recommended approach to cache the necessary requires for the _shell.nix_ is to run the following:
```bash
nix-store -qR --include-outputs $(nix-instantiate shell.nix) | cachix push <name>
```
Unfortunately, this includes all **build time** dependencies; which is way too broad of a graph to cache. The desired transitive closure is the _runtime_ closure of the _buildInputs_

Here we can see how large the **build closure** of the above example is
```bash
nix-store -qR --include-outputs $(nix-instantiate shell.nix) | head -n 10

warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/b7irlwi2wjlx5aj1dghx4c8k3ax6m56q-busybox.drv
/nix/store/bzq60ip2z5xgi7jk6jgdw8cngfiwjrcm-bootstrap-tools.tar.xz.drv
/nix/store/wzdwpgqf2384hr2npma78mqillg5lv08-unpack-bootstrap-tools.sh
/nix/store/0zhkga32apid60mm7nh92z2970im5837-bootstrap-tools.drv
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh
/nix/store/4ygqr4w06zwcd2kcxa6w3441jijv0pvx-strip.sh
/nix/store/6k829xz9v508ncxfcf2p1b8g1wq54946-patch-shebangs.sh
/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh
/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
```
```bash
nix-store -qR --include-outputs $(nix-instantiate shell.nix) | wc

warning: you did not specify '--add-root'; the result might be removed by the garbage collector
   2093    2093  139650
```
If instead `mkShell` generated a _dummy file_ that only contained the package names; the transitive closure would be much smaller.
```nix
let nixpkgs = import <nixpkgs> {};
in
with nixpkgs;
with stdenv;
with stdenv.lib;
writeText "example-shell" 
''
 ${chromium}
''
```
```bash
$nix-store --query --requisites $(nix-build --no-out-link chromium.nix) | wc -l

187
```
Here we can see the runtime closure is **187 vs. 2093**

## Proposal

`mkShell` should collect all `buildInputs` and write them to a text file.
This means that `mkShell` can be "built" but doesn't generate anything meaningful except a list of all direct inputs.

NB* Ideally the output should include all immediate inputs; even the ones not reference in _buildInputs_ but used directly in other parts of the derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95191
