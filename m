From: "HenkKalkwater" <HenkKalkwater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixops does not build due to some of its dependencies no longer supporting Python 2
Date: Mon, 08 Nov 2021 20:45:35 +0000
Message-ID: <145109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145109
X-GitHub-Login: HenkKalkwater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug
For me, at commit b67e752c29f18a0ca5534a07661366d6a2c2e649 (latest `nixos-unstable` release) and at commit 89ec09c85893fa1c9169aa14509e19e697871f20 (latest in the `staging-next` branch), does not build anymore, due some of its dependencies having no Python 2 support anymore.

As far as I can see, `filelock` dropped Python 2 support since release 3.3.0 (nixpkgs commit e7c94d7f48c2b30c284b11e780bf4b7d196087d0) and later this has been enforced within nixpkgs at commit 877cca04d1f8fb6081808fff16b2d50352a4f6fe. And `filelock` is an indirect dependency of `requests`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a simple nixops-shell that pins nixpkgs to a certain version by placing the following files in a directory:
    ```nix
    # pin.nix
    let 
      hostPkgs = import <nixpkgs> {};
      pinnedPkgs = builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/89ec09c85893fa1c9169aa14509e19e697871f20.tar.gz; 
    in import pinnedPkgs {
      config.allowUnfree = true;
   }
   ```
   ```nix
   # shell.nix
   let
     pkgs = import ./pin.nix;
   in pkgs.stdenv.mkDerivation {
     name = "nixops-env";
     NIX_PATH="nixpkgs=${pkgs.path}";
     buildInputs = [ pkgs.nixops ];
   }
   ```
2. Run `nix-shell` in the current directory.

### Expected behavior
Nixops builds fine and a nix-shell will be entered

### Additional context
Backtrace:
```
error: while evaluating the attribute 'buildInputs' of the derivation 'nixops-env' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'buildInputs' of the derivation 'nixops-1.7' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-boto-2.49.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-requests-2.26.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-urllib3-1.26.2' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'dev.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-cryptography-3.3.2' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-hypothesis-4.57.1' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-pytest-xdist-1.34.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'getOutput' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/attrsets.nix:489:23, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:117:35, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:2666:14:
while evaluating 'makeOverridable' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:67:24, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/python-modules/filelock/default.nix:1:1, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:32:37, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/python-modules/filelock/default.nix:9:1:
while evaluating 'makeOverridable' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:67:24, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:34:12:
while evaluating anonymous function at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:69:16:
filelock-3.3.0 not supported for interpreter python2.7
```
### Notify maintainers
nixops: @adisbladis @aminechikhaoui @edolstra @rob @domenkozar
filelock: @hyphon81

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[chris@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.14-1-default, openSUSE Tumbleweed, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-20.09pre240426.f9567594d5a"`
 - channels(chris): `"nixos-21.11pre308897.e41ba381140, nixpkgs-21.11pre309015.01066edddd7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
  - nixpkgs.nixops
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145109
