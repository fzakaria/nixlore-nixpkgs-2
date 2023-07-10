From: "Cameron Fyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mprime-primenet: 30.19b14 -> 31.07b02
Date: Mon, 10 Jul 2023 06:38:00 +0000
Message-ID: <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
In-Reply-To: <242600@nixpkgs.nixlore.dev>
References: <242600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242600/commits/c34cb0963d91bc7b205d73458dfd0eb2a062ac58
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux moves to 31.07b02, the newest official build (2026-09-06). The Mac
build moves to 31.04b04, the newest one published for macOS. Downloads now
come from download.mersenne.ca, where mersenne.org links its releases.

Also installs the readme and undoc.txt (the prime.txt settings reference)
and declares the binary source provenance.

Generated with Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mp/mprime-primenet/package.nix | 33 +++++++++++++--------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mp/mprime-primenet/package.nix b/pkgs/by-name/mp/mprime-primenet/package.nix
index d347f4d8f80b..fb20af81293c 100644
--- a/pkgs/by-name/mp/mprime-primenet/package.nix
+++ b/pkgs/by-name/mp/mprime-primenet/package.nix
@@ -15,26 +15,33 @@ let
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
-  version = "30.19b14";
-
-  target =
+  # The newest official build for each platform. Mac builds are published less
+  # often than Linux ones, so the two versions can differ.
+  release =
     {
-      "x86_64-linux" = "linux64";
-      "x86_64-darwin" = "MacOSX";
+      "x86_64-linux" = {
+        version = "31.07b02";
+        target = "linux64";
+        sha256 = "d275ffa06e826bc84aa6f97f7bd3cd342794b80c0b4f9a73022da85a0b35f3b1";
+      };
+      "x86_64-darwin" = {
+        version = "31.04b04";
+        target = "MacOSX";
+        sha256 = "237d0b5826d24bbb29583c8ad87565865a00af5085cd267a162b4b35c5a8b960";
+      };
     }
     ."${stdenv.hostPlatform.system}" or throwSystem;
 
-  sha256 =
-    {
-      "x86_64-linux" = "ccd48d2ceebfe583003dbf8ff1dca8d744e98bf7ed4124e482bd6a3a06eaf507";
-      "x86_64-darwin" = "520dbf6e6dbd6184626bfae02e8e2d8ba4d4ab081d138a73a3852f08ece1ea6a";
-    }
-    ."${stdenv.hostPlatform.system}" or throwSystem;
+  inherit (release) version target sha256;
+
+  # "31.07b02" -> "31.07", the directory the build is published in.
+  minorVersion = lib.head (lib.splitString "b" version);
+  majorVersion = lib.head (lib.splitString "." version);
 
   tarballName = "p95v${lib.replaceStrings [ "." ] [ "" ] version}.${target}.tar.gz";
 
   tarball = fetchurl {
-    url = "https://www.mersenne.org/download/software/v30/30.19/${tarballName}";
+    url = "https://download.mersenne.ca/gimps/v${majorVersion}/${minorVersion}/${tarballName}";
     inherit sha256;
   };
 
@@ -70,6 +77,7 @@ stdenv.mkDerivation {
     runHook preInstall
 
     install -m755 -D mprime $out/bin/mprime
+    install -m644 -D -t $out/share/doc/mprime readme.txt undoc.txt whatsnew.txt stress.txt
 
     runHook postInstall
   '';
@@ -86,6 +94,7 @@ stdenv.mkDerivation {
     # Unfree, because of a license requirement to share prize money if you find
     # a suitable prime. http://www.mersenne.org/legal/#EULA
     license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
