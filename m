From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: don't try to set CARGO_FEATURE_ variables for dep: features
Date: Sun, 07 Aug 2022 23:17:00 +0000
Message-ID: <185612.patch.d5baefeb34c0@nixpkgs.nixlore.dev>
In-Reply-To: <185612@nixpkgs.nixlore.dev>
References: <185612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185612/commits/d5baefeb34c0a1e64d8b2e00ba4c19b4a272f01f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These features are internal-only, have special characters that bash
doesn't support in variable names, and aren't normally given
environment variables by cargo as far as I can tell.

(cherry picked from commit ede639a8d63f2c6da0944cab441955ca16e9cce5)
(cherry picked from commit a94a643de982df1a1e94fb09fb6bc974def243ef)
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index ab6b867725f1..bc0aa36f17d5 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -257,9 +257,14 @@ stdenv.mkDerivation (rec {
 
     # Create a list of features that are enabled by the crate itself and
     # through the features argument of buildRustCrate. Exclude features
-    # with a forward slash, since they are passed through to dependencies.
+    # with a forward slash, since they are passed through to dependencies,
+    # and dep: features, since they're internal-only and do nothing except
+    # enable optional dependencies.
     crateFeatures = lib.optionals (crate ? features)
-      (builtins.filter (f: !lib.hasInfix "/" f) (crate.features ++ features));
+      (builtins.filter
+        (f: !(lib.hasInfix "/" f || lib.hasPrefix "dep:" f))
+        (crate.features ++ features)
+      );
 
     libName = if crate ? libName then crate.libName else crate.crateName;
     libPath = if crate ? libPath then crate.libPath else "";
