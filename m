From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] pkgs.inputDerivation: Add pkg.inputDerivation alternative for __cleanAttrs packages
Date: Sun, 19 Feb 2023 23:31:00 +0000
Message-ID: <217243.patch.3abc47ff8784@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/3abc47ff878460e83f0bd90e6061b9826d06bead
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 33 +++++++++++++++++++++++++
 pkgs/stdenv/generic/make-derivation.nix |  3 +++
 2 files changed, 36 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index d8b4ae5dd97f..fb39cad750d0 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -886,4 +886,37 @@ rec {
     outputHash = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
     preferLocalBuild = true;
   } "mkdir $out";
+
+
+  # A derivation that always builds successfully and whose runtime
+  # dependencies are the original derivations build time dependencies
+  # This allows easy building and distributing of all derivations
+  # needed to enter a nix-shell with
+  #   nix-build shell.nix -A inputDerivation
+  inputDerivation = pkg: pkg.overrideAttrs (derivationArg: {
+    # Add a name in case the original drv didn't have one
+    name = derivationArg.name or (if derivationArg?pname then derivationArg.pname + (if derivationArg?version then "-${derivationArg.version}" else "") else "inputDerivation");
+    # This always only has one output
+    outputs = [ "out" ];
+
+    # Propagate the original builder and arguments, since we override
+    # them and they might contain references to build inputs
+    # NOTE: keep in sync with mkDerivation
+    _derivation_original_builder = derivationArg.realBuilder or stdenv.shell;
+    _derivation_original_args = derivationArg.args or ["-e" (derivationArg.builder or ../stdenv/generic/default-builder.sh)];
+
+    builder = stdenv.shell;
+    # The bash builtin `export` dumps all current environment variables,
+    # which is where all build input references end up (e.g. $PATH for
+    # binaries). By writing this to $out, Nix can find and register
+    # them as runtime dependencies (since Nix greps for store paths
+    # through $out to find them)
+    args = [ "-c" "export > $out" ];
+
+    # inputDerivation produces the inputs; not the outputs, so any
+    # restrictions on what used to be the outputs don't serve a purpose
+    # anymore.
+    disallowedReferences = [ ];
+    disallowedRequisites = [ ];
+  });
 }
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index e68810dbb38a..1a9dc749c314 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -315,7 +315,9 @@ else let
           else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
         );
     }) // lib.optionalAttrs __structuredAttrs { env = checkedEnv; } // {
+      # NOTE: keep in sync with trivial-builders.nix#inputDerivation
       builder = attrs.realBuilder or stdenv.shell;
+      # NOTE: keep in sync with trivial-builders.nix#inputDerivation
       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
       inherit stdenv;
 
@@ -549,6 +551,7 @@ lib.extendDerivation
   validity.handled
   (
     lib.optionalAttrs (! attrs.__cleanAttrs or false) {
+     # TODO: reuse pkgs.inputDerivation instead
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
      # This allows easy building and distributing of all derivations
