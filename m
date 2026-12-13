From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jruby: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:42:40 +0000
Message-ID: <602059.patch.43417f17ba8b@nixpkgs.nixlore.dev>
In-Reply-To: <602059@nixpkgs.nixlore.dev>
References: <602059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602059/commits/43417f17ba8bcd4daff86e73b06d589668b601f4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/jruby/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index 2bd3693cb89d..0ac6183d1995 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   callPackage,
   fetchurl,
   fetchMavenArtifact,
@@ -23,8 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uKAm84qphGGgTtCqCyCJHOJX7L5T4SRxnOnuW4BFJfE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  # Shebangs of jruby.sh, ruby and the wrapped jruby
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     mkdir -pv $out/share/jruby/docs
     mv * $out
@@ -50,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    PATH=$out/bin:$PATH patchShebangs $out/bin
+    HOST_PATH=$out/bin:$HOST_PATH patchShebangs --host $out/bin
   '';
 
   passthru = rec {
