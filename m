From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracebox: add version test
Date: Sat, 17 Sep 2022 00:25:36 +0000
Message-ID: <191584.patch.f0f097ceb8d1@nixpkgs.nixlore.dev>
In-Reply-To: <191584@nixpkgs.nixlore.dev>
References: <191584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191584/commits/f0f097ceb8d145f408416eb3d3152275f6a53bdc
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tracebox/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/tracebox/default.nix b/pkgs/tools/networking/tracebox/default.nix
index 3c3277e2bc7d..33bb443e3710 100644
--- a/pkgs/tools/networking/tracebox/default.nix
+++ b/pkgs/tools/networking/tracebox/default.nix
@@ -5,6 +5,8 @@
 , libpcap
 , lua5_1
 , json_c
+, testers
+, tracebox
 }:
 stdenv.mkDerivation rec {
   pname = "tracebox";
@@ -25,6 +27,11 @@ stdenv.mkDerivation rec {
     json_c
   ];
 
+  postPatch = ''
+    sed -i configure.ac \
+      -e 's,$(git describe .*),${version},'
+  '';
+
   configureFlags = [
     "--with-lua=yes"
     "--with-libpcap=yes"
@@ -35,6 +42,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests.version = testers.testVersion {
+    package = tracebox;
+    command = "tracebox -V";
+  };
+
   meta = with lib; {
     homepage = "http://www.tracebox.org/";
     description = "A middlebox detection tool";
