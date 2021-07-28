From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Wed, 28 Jul 2021 09:23:23 +0000
Message-ID: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `sdk` attribute on `darwin.apple_sdk` doesn't exist on `aarch64-darwin`. I've tracked down this difference to [this line](https://github.com/NixOS/nixpkgs/blob/f4ce33bf06b56bf5f7792127d1accf8823d30bd8/pkgs/top-level/darwin-packages.nix#L45) in `pkgs/top-level/darwin-packages.nix`, which specifies the use of a different Apple SDK version on aarch64. [This version](https://github.com/NixOS/nixpkgs/blob/a66d9f9b000f7ddf07d0a5ed1d729a1f36c179c6/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L45) of the Apple SDK derivation doesn't have an `sdk` attribute, instead defining `darwin.apple_sdk.MacOSX-SDK`. `MacOSX-SDK` is not quite a drop in replacement for `sdk`, as the derivation has a slightly different file structure. I was able to hack a proof of concept fix by applying the following changes
```diff
diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index 44b119e1a23..1e476b92781 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -28,6 +28,7 @@ let
 
       mkdir $out
       cp -r System usr $out/
+      cp -r usr/* $out
     '';
 
     passthru = {
@@ -43,6 +44,7 @@ let
     # TODO: this is nice to be private. is it worth the callPackage above?
     # Probably, I don't think that callPackage costs much at all.
     inherit MacOSX-SDK;
+    sdk = MacOSX-SDK;
 
     Libsystem = callPackage ./libSystem.nix {};
```
This fix allowed nix to at least get past the evaluation stage. As the Apple SDK derivation is a low-level dependency, it will take a while to recompile on my machine and test that it is completely successful. I will make sure to update as soon as it is done.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout master
2. `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 ` to force `aften` to evaluate (or checkout #131666)
3. `nix-build . -A webkitgtk`

Result:
```
error: attribute 'sdk' missing

       at /Users/angustrau/Documents/git/nixpkgs-2/pkgs/top-level/all-packages.nix:18902:63:

        18901|
        18902|   webkitgtk = callPackage ../development/libraries/webkitgtk {
             |                                                               ^
        18903|     harfbuzz = harfbuzzFull;
(use '--show-trace' to show detailed location information)
```
### Expected behavior
This is expected to evaluate successfully.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I first ran into this issue while debugging a failing test on #131666, where `webkitgtk` was failing to evaluate. (`aften` is a transitive dependency of `webkitgtk`). From a quick grep `webkitgtk` appears to be the only [user  of `darwin.apple_sdk.sdk`](https://github.com/NixOS/nixpkgs/blob/a66d9f9b000f7ddf07d0a5ed1d729a1f36c179c6/pkgs/development/libraries/webkitgtk/default.nix#L180).

### Notify maintainers

@thefloweringash

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(angustrau): `""`
 - channels(root): `"nixpkgs-21.11pre303315.16105403bdd"`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- darwin.apple_sdk
- webkitgtk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131791
