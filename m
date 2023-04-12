From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 06:45:26 +0000
Message-ID: <194475.rc1163692308@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1163692308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -132,34 +129,36 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
> [...]
>      # default to Rust's platforms
>      platforms = rustc.meta.platforms;
> -  } // meta;
> -})
> +  } // (previousAttrs.meta or {});
> +};
> +
> +in args: (stdenv.mkDerivation args).overrideAttrs rustOverride

Rather than passing the `buildRustPackage` to `mkDerivation` and then removing them with `removeFromBuilderEnv`. You could remove them here and then pass them to `rustOverride`.

```patch
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b7ae02daae0..23ae8f6b6ac 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -19,13 +19,14 @@
 
 let rustOverride =
 
+rustAttrs:
 finalAttrs:
 
 let
   cargoPatches = finalAttrs.cargoPatches or [];
   buildType = finalAttrs.buildType or "release";
   checkType = finalAttrs.checkType or buildType;
-  cargoLock = finalAttrs.cargoLock or null;
+  cargoLock = rustAttrs.cargoLock or null;
   cargoVendorDir = finalAttrs.cargoVendorDir or null;
   buildNoDefaultFeatures = finalAttrs.buildNoDefaultFeatures or false;
   checkNoDefaultFeatures = finalAttrs.checkNoDefaultFeatures or buildNoDefaultFeatures;
@@ -33,7 +34,7 @@ let
   checkFeatures = finalAttrs.checkFeatures or buildFeatures;
   useNextest = finalAttrs.useNextest or false;
   auditable = finalAttrs.auditable or false; # TODO: change to true
-  depsExtraArgs = finalAttrs.depsExtraArgs or { };
+  depsExtraArgs = rustAttrs.depsExtraArgs or { };
 
   # Toggles whether a custom sysroot is created when the target is a .json file.
   __internal_dontAddSysroot = finalAttrs.__internal_dontAddSysroot or false;
@@ -57,7 +58,7 @@ let
       preUnpack = finalAttrs.preUnpack or null;
       unpackPhase = finalAttrs.unpackPhase or null;
       postUnpack = finalAttrs.postUnpack or null;
-      cargoUpdateHook = finalAttrs.cargoUpdateHook or "";
+      cargoUpdateHook = rustAttrs.cargoUpdateHook or "";
       # Name for the vendored dependencies tarball
       name = finalAttrs.cargoDepsName or finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
       patches = cargoPatches;
@@ -85,7 +86,6 @@ let
 
 in
 
-
 previousAttrs:
 
 lib.optionalAttrs useSysroot {
@@ -95,7 +95,6 @@ lib.optionalAttrs useSysroot {
     information.
   '' ("--sysroot ${sysroot} " + (finalAttrs.RUSTFLAGS or ""));
 } // {
-  removeFromBuilderEnv = [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ];
 
   inherit cargoDeps;
 
@@ -159,4 +158,9 @@ lib.optionalAttrs useSysroot {
   } // (previousAttrs.meta or {});
 };
 
-in args: (stdenv.mkDerivation args).overrideAttrs rustOverride
+in
+args:
+let
+  derivationArgs = finalAttrs: builtins.removeAttrs (if builtins.isFunction finalAttrs then args finalAttrs else args) [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ];
+in
+(stdenv.mkDerivation derivationArgs).overrideAttrs (rustOverride args)
```

**Edit:** Getting infinite recursion :disappointed: Would be nice to have https://github.com/NixOS/nix/pull/4154
