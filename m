From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink1-tool: 1.98a -> 2.1.0
Date: Sun, 27 Dec 2020 16:53:41 +0000
Message-ID: <107734.patch.fc65f3448a1f@nixpkgs.nixlore.dev>
In-Reply-To: <107734@nixpkgs.nixlore.dev>
References: <107734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107734/commits/fc65f3448a1fc0db4cc5ac4608eae534f8306349
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/blink1-tool/default.nix | 39 ++++++++++++++-----------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/blink1-tool/default.nix b/pkgs/tools/misc/blink1-tool/default.nix
index 5bf38f1b0e7a..e01ddde6be94 100644
--- a/pkgs/tools/misc/blink1-tool/default.nix
+++ b/pkgs/tools/misc/blink1-tool/default.nix
@@ -1,30 +1,35 @@
-{ stdenv, fetchurl, libusb1, pkgconfig, ... }:
+{ stdenv, fetchFromGitHub, libusb1, udev, pkg-config }:
 
 stdenv.mkDerivation rec {
-  pname = "blink1";
-  version = "1.98a";
+  pname = "blink1-tool";
+  version = "2.1.0";
 
-  src = fetchurl {
-    url = "https://github.com/todbot/blink1/archive/v${version}.tar.gz";
-    sha256 = "1waci6hccv5i50v5d3z7lx4h224fbkj66ywfynnsgn46w0jm6imv";
+  src = fetchFromGitHub {
+    owner = "todbot";
+    repo = "blink1-tool";
+    rev = "v${version}";
+    sha256 = "Wsbc6KAs804sx2Nhlqu1zXgZ1iX/44zNQQj32g2j7zQ=";
+    fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libusb1 ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libusb1 udev ];
 
-  configurePhase = ''
-    cd commandline
-  '';
+  makeFlags = [ "GIT_TAG=v${version}" ];
+
+  buildFlags = [ "blink1-tool" "lib" ];
 
-  installPhase = ''
-    PREFIX=$out make install
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+  installTargets = [ "install-lib" ];
+  postInstall = ''
+    install -D blink1-tool $out/bin/blink1-tool
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Command line client for the blink(1) notification light";
     homepage = "https://blink1.thingm.com/";
-    license = stdenv.lib.licenses.cc-by-sa-30;
-    maintainers = [ stdenv.lib.maintainers.cransom ];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.cc-by-sa-30;
+    maintainers = with maintainers; [ cransom ];
+    platforms = platforms.linux;
   };
 }
