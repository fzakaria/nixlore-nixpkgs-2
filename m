From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] Revert "pkgs.inputDerivation: Add pkg.inputDerivation alternative for __cleanAttrs packages"
Date: Sun, 19 Feb 2023 23:31:13 +0000
Message-ID: <217243.patch.2295009ca39d@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/2295009ca39d35552807e6a2c1c7d2bbdf29b7ea
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not add this until we've decided what inputDerivation is
and how it fits in with cleanAttrs and the possible devShell
attribute
 - https://github.com/NixOS/nixpkgs/pull/206728

This reverts commit 99e1be309a70bfb8476b1892b8d102065860b2be.
---
 pkgs/build-support/trivial-builders.nix | 33 -------------------------
 pkgs/stdenv/generic/make-derivation.nix |  3 ---
 2 files changed, 36 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index fb39cad750d0..d8b4ae5dd97f 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -886,37 +886,4 @@ rec {
     outputHash = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
     preferLocalBuild = true;
   } "mkdir $out";
-
-
-  # A derivation that always builds successfully and whose runtime
-  # dependencies are the original derivations build time dependencies
-  # This allows easy building and distributing of all derivations
-  # needed to enter a nix-shell with
-  #   nix-build shell.nix -A inputDerivation
-  inputDerivation = pkg: pkg.overrideAttrs (derivationArg: {
-    # Add a name in case the original drv didn't have one
-    name = derivationArg.name or (if derivationArg?pname then derivationArg.pname + (if derivationArg?version then "-${derivationArg.version}" else "") else "inputDerivation");
-    # This always only has one output
-    outputs = [ "out" ];
-
-    # Propagate the original builder and arguments, since we override
-    # them and they might contain references to build inputs
-    # NOTE: keep in sync with mkDerivation
-    _derivation_original_builder = derivationArg.realBuilder or stdenv.shell;
-    _derivation_original_args = derivationArg.args or ["-e" (derivationArg.builder or ../stdenv/generic/default-builder.sh)];
-
-    builder = stdenv.shell;
-    # The bash builtin `export` dumps all current environment variables,
-    # which is where all build input references end up (e.g. $PATH for
-    # binaries). By writing this to $out, Nix can find and register
-    # them as runtime dependencies (since Nix greps for store paths
-    # through $out to find them)
-    args = [ "-c" "export > $out" ];
-
-    # inputDerivation produces the inputs; not the outputs, so any
-    # restrictions on what used to be the outputs don't serve a purpose
-    # anymore.
-    disallowedReferences = [ ];
-    disallowedRequisites = [ ];
-  });
 }
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8a8b4d88cd01..a75c0c45ddd2 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -315,9 +315,7 @@ else let
           else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
         );
     }) // lib.optionalAttrs __structuredAttrs { env = checkedEnv; } // {
-      # NOTE: keep in sync with trivial-builders.nix#inputDerivation
       builder = attrs.realBuilder or stdenv.shell;
-      # NOTE: keep in sync with trivial-builders.nix#inputDerivation
       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
       inherit stdenv;
 
@@ -555,7 +553,6 @@ lib.extendDerivation
   validity.handled
   (
     lib.optionalAttrs (! attrs.__cleanAttrs or false) {
-     # TODO: reuse pkgs.inputDerivation instead
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
      # This allows easy building and distributing of all derivations
