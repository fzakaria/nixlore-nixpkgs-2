From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] It's working!
Date: Thu, 31 Aug 2023 19:32:01 +0000
Message-ID: <252627.patch.ccf2bbfb5199@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/ccf2bbfb5199443b631adb0fc18a5cc7d7f14592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/dorion/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
index a69f506c085e2..352d1b217abc1 100644
--- a/pkgs/applications/networking/instant-messengers/dorion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -14,11 +14,10 @@
 stdenv.mkDerivation rec {
   name = "dorion";
   version = "1.0.1";
-  sourceRoot = ".";
 
   src = fetchurl {
-    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/Dorion_${version}_amd64_portable.tar.gz";
-    sha256 = "sha256-QvETUcnN2pFSlaXPzylmrqxDrI3aT0/YqwjHsiPpFNk=";
+    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/Dorion_${version}_amd64.deb";
+    sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";
   };
 
   runtimeDependencies = [
@@ -41,9 +40,14 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-bad
   ];
 
+  unpackCmd = "dpkg-deb -x $curSrc source";
+
   installPhase = ''
     mkdir -p $out/bin
-    mv html icons injection plugins themes dorion $out/bin
+    mv usr/share/ $out
+    mkdir -p $out/usr/lib/dorion/data/usr
+    mv usr/{bin,lib} $out/usr/lib/dorion/data/usr
+    ln -s $out/usr/lib/dorion/data/usr/bin/dorion $out/bin/dorion
   '';
 
   meta = with lib; {
