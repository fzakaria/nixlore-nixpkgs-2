From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 25 Jan 2024 06:31:15 +0000
Message-ID: <239384.c1909437265@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1909437265
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the `rustPlatform` issue. It’s picking up the wrong `stdenv` from `rust.envVars.setEnv`. The following patch makes it build, but I’m not sure it’s the correct solution.

```patch
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e22cb6d594af..1caecec68793 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -1,9 +1,12 @@
-{ lib, buildPackages, callPackage, cargo-auditable, stdenv, runCommand }@prev:
+{ lib, buildPackages, callPackage, cargo-auditable, rust, stdenv, runCommand }@prev:
+
+lib.makeOverridable (
 
 { rustc
 , cargo
 , cargo-auditable ? prev.cargo-auditable
 , stdenv ? prev.stdenv
+, buildPackages ? prev.buildPackages
 , ...
 }:
 
@@ -36,5 +39,11 @@ rec {
   # Hooks
   inherit (callPackage ../../../build-support/rust/hooks {
     inherit stdenv cargo rustc;
+    rust = prev.rust.override ({
+      inherit stdenv;
+    } // lib.optionalAttrs stdenv.buildPlatform.isDarwin {
+      buildPackages = buildPackages // { inherit stdenv; };
+    });
   }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2b5af7ee3e9..b697a577a5f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3124,7 +3124,10 @@ with pkgs;
 
   wayst = callPackage ../applications/terminal-emulators/wayst { };
 
-  wezterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/wezterm {
+  wezterm = callPackage ../applications/terminal-emulators/wezterm {
+    rustPlatform = if stdenv.isDarwin
+      then rustPlatform.override { stdenv = overrideSDK stdenv "11.0"; }
+      else rustPlatform;
     inherit (darwin.apple_sdk_11_0.frameworks) Cocoa CoreGraphics Foundation UserNotifications System;
   };
 
```
