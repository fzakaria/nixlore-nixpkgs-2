From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate does not support propagated inputs
Date: Sat, 20 Aug 2022 16:56:02 +0000
Message-ID: <187618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187618
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
adding propagatedBuildInputs or propagatedNativeBuildInputs in crateOverrides does not have any effect

end goal: add `rustPlatform.bindgenHook` to propagatedBuildInputs of the bindgen crate, so that everything that use bingen magically works with crate2nix

### Steps To Reproduce
Steps to reproduce the behavior:
in the repository of [nix-du](https://github.com/symphorien/nix-du) (which uses crate2nix and can be built with `nix-build .`, and has bindgen as build dependency) try to apply this patch:
```diff
diff --git a/nix-du.nix b/nix-du.nix
index cfad958..9da4ed7 100644
--- a/nix-du.nix
+++ b/nix-du.nix
@@ -3,6 +3,11 @@ let
   cargo = import ./Cargo.nix {
     inherit pkgs;
     defaultCrateOverrides = defaultCrateOverrides // {
+      bindgen = attrs: {
+        propagatedBuildInputs = [
+          rustPlatform.bindgenHook
+        ];
+      };
       nix-du = attrs: {
         buildInputs = [
           boost
@@ -11,7 +16,6 @@ let
         ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
         nativeBuildInputs = [
           pkg-config
-          rustPlatform.bindgenHook
         ] ++ lib.optional stdenv.isDarwin xcbuild;
       };
     };
```
and suddenly it does not build anymore because bindgenHook did not have any effect.


### Expected behavior
propagatedBuildInputs of a crate are added to the buildInputs of dependent crates. same for propagatedNativeBuildInputs. It should also respect cross (ie propagatedBuildInputs of something in nativeBuildInputs goes in nativeBuildInputs, not buildInputs).

### Additional context
it's not really a bug, just not implemented, and I had a look at the code and it does not look easy

### Notify maintainers
according to the history of the corresponding files
@zowoq @happysalada @andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187618
