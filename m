From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Utilise recommended changes reducing build dependencies and following darwin patterns more closely. Note; this changeset does maintain the symlinking of $out/usr/local/bin in order to resolve an issue with crashing.
Date: Wed, 06 Apr 2022 07:01:20 +0000
Message-ID: <167488.patch.b0a396b9bf51@nixpkgs.nixlore.dev>
In-Reply-To: <167488@nixpkgs.nixlore.dev>
References: <167488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167488/commits/b0a396b9bf5166304e730d35540fe41b7b833951
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/dockutil/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index 3f52258612d0..141ccd63370b 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenv, fetchurl, xar, cpio, gzip }:
-
+{ lib, stdenv, fetchurl, libarchive, p7zip }:
 stdenv.mkDerivation rec {
   pname = "dockutil";
   version = "3.0.2";
@@ -11,19 +10,20 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ xar cpio gzip ];
+  nativeBuildInputs = [ libarchive p7zip ];
 
   unpackPhase = ''
-    xar -x -f $src
+    7z x $src
+    bsdtar -xf Payload~
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     mkdir -p $out/usr/local/bin
-    mv ./Payload ./Payload.gz
-    gzip -cd ./Payload.gz | cpio -idm
-    cp ./usr/local/bin/dockutil $out/usr/local/bin
+    install -Dm755 usr/local/bin/dockutil -t $out/usr/local/bin
     ln -rs $out/usr/local/bin/dockutil $out/bin/dockutil
+    runHook postInstall
   '';
 
   meta = with lib; {
