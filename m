From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 18:31:53 +0000
Message-ID: <216355.patch.50bc089a03ab@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355/commits/50bc089a03abad64b0cc907b453c693df6a568d3
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides an sbom file of all dependencies used by a rust
derivation.
Because rust builds will download dependencies directly from the
internet, we can't infer them via nix itself and would need those to be
exposed.

This is intended to be used like:
```
nix build -f . <derivation>.passthru.sbom
```
---
 .../rust/build-rust-package/default.nix       | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b057d1681b03..252aa6bece6d 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -12,6 +12,7 @@
 , cargo
 , cargo-auditable
 , cargo-auditable-cargo-wrapper
+, cargo-cyclonedx
 , rustc
 , libiconv
 , windows
@@ -154,7 +155,28 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   strictDeps = true;
 
-  passthru = { inherit cargoDeps; } // (args.passthru or {});
+  passthru = {
+    inherit cargoDeps;
+    sbom = stdenv.mkDerivation {
+      name = "${args.pname}-${args.version}-sbom.json";
+      nativeBuildInputs = [
+        cargoSetupHook
+        cargoBuildHook
+        cargo-cyclonedx
+      ];
+      inherit src cargoDeps;
+
+      buildPhase = ''
+        eval "$cargoDepsHook"
+
+        # Ignore badly written licenses for now: https://github.com/CycloneDX/cyclonedx-rust-cargo/issues/321
+        cargo cyclonedx -vv -f json || :
+      '';
+      installPhase = ''
+        mv /build/source/bom.json $out
+      '';
+    };
+  } // (args.passthru or { });
 
   meta = {
     # default to Rust's platforms
