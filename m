From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] apply more suggestions manually
Date: Sat, 30 Apr 2022 00:12:03 +0000
Message-ID: <170953.patch.7757aef5b01c@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/7757aef5b01cf01c3e6abbaaf3af134f18c02e18
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/default.nix       |  8 ++++----
 pkgs/servers/photoprism/frontend.nix      |  3 +--
 pkgs/servers/photoprism/libtensorflow.nix | 14 ++++++--------
 3 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
index 093ab3699728..392073d0e649 100644
--- a/pkgs/servers/photoprism/default.nix
+++ b/pkgs/servers/photoprism/default.nix
@@ -58,11 +58,11 @@ stdenv.mkDerivation {
     # install backend
     ln -s ${backend}/bin/photoprism $out/bin/photoprism
     # install frontend
-    cp -r ${frontend}/assets $out/
+    ln -r ${frontend}/assets $out/
     # install tensorflow models
-    cp -r ${nasnet}/nasnet $out/assets
-    cp -r ${nsfw}/nsfw $out/assets
-    cp -r ${facenet}/facenet $out/assets
+    ln -r ${nasnet}/nasnet $out/assets
+    ln -r ${nsfw}/nsfw $out/assets
+    ln -r ${facenet}/facenet $out/assets
 
     runHook postInstall
   '';
diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
index e9413254d168..44ef7308549e 100644
--- a/pkgs/servers/photoprism/frontend.nix
+++ b/pkgs/servers/photoprism/frontend.nix
@@ -32,8 +32,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -r assets $out/
+    install -Dt $out/assets
 
     runHook postInstall
   '';
diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
index 13fc750d4285..fbae1665e8c9 100644
--- a/pkgs/servers/photoprism/libtensorflow.nix
+++ b/pkgs/servers/photoprism/libtensorflow.nix
@@ -15,14 +15,12 @@ stdenv.mkDerivation rec {
         aarch64-linux = "sha256-qnj4vhSWgrk8SIjzIH1/4waMxMsxMUvqdYZPaSaUJRk=";
       }.${system};
 
-      url =
-        let
-          systemName = {
-            x86_64-linux = "amd64";
-            aarch64-linux = "arm64";
-          }.${system};
-        in
-        "https://dl.photoprism.app/tensorflow/${systemName}/libtensorflow-${systemName}-${version}.tar.gz";
+      url = let
+        systemName = {
+          x86_64-linux = "amd64";
+          aarch64-linux = "arm64";
+        }.${system};
+      in "https://dl.photoprism.app/tensorflow/${systemName}/libtensorflow-${systemName}-${version}.tar.gz";
     })
     # Upstream tensorflow tarball (with .h's photoprism's tarball is missing)
     (fetchurl {
