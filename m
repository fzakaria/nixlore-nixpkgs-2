From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/config: add alwaysAllowSubstitutes
Date: Mon, 13 Mar 2023 19:18:44 +0000
Message-ID: <221048.patch.d5fdf4841b39@nixpkgs.nixlore.dev>
In-Reply-To: <221048@nixpkgs.nixlore.dev>
References: <221048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221048/commits/d5fdf4841b39b3437fe6493bce3f17ab278ed309
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a new nixpkgs config option, `alwaysAllowSubstitutes`
which causes `allowSubstitutes` to always be `true`.

This is extremely useful for users with fast connections to their cache,
and who prefer to _always_ fetch something from cache. In particular,
those using `nix-build-uncached` could benefit from this.
---
 pkgs/stdenv/generic/make-derivation.nix | 6 +++++-
 pkgs/top-level/config.nix               | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6bf319d07308..dc2ee27cb9ba 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -288,7 +288,8 @@ else let
        "nativeCheckInputs" "nativeInstallCheckInputs"
        "__darwinAllowLocalNetworking"
        "__impureHostDeps" "__propagatedImpureHostDeps"
-       "sandboxProfile" "propagatedSandboxProfile"]
+       "sandboxProfile" "propagatedSandboxProfile"
+       "allowSubstitutes"]
        ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
@@ -486,6 +487,9 @@ else let
     lib.optionalAttrs (attrs ? allowedRequisites) {
       allowedRequisites =
         lib.mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+    } //
+    lib.optionalAttrs (attrs ? allowSubstitutes) {
+      allowSubstitutes = if config.alwaysAllowSubstitutes then true else attrs.allowSubstitutes;
     };
 
   validity = checkMeta { inherit meta attrs; };
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 1de93a9f3fde..180d9a42771c 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -63,6 +63,10 @@ let
       feature = "set `__contentAddressed` to true by default";
     };
 
+    alwaysAllowSubstitutes = mkMassRebuild {
+      feature = "set `allowSubstitutes` to true always";
+    };
+
     allowAliases = mkOption {
       type = types.bool;
       default = true;
