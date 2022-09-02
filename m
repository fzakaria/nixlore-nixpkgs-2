From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxplayer-plparser: 1.0.2 -> 1.0.3
Date: Fri, 02 Sep 2022 01:23:25 +0000
Message-ID: <189389.patch.5bb2d5f756ef@nixpkgs.nixlore.dev>
In-Reply-To: <189389@nixpkgs.nixlore.dev>
References: <189389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189389/commits/5bb2d5f756efd699ff93f2f07b880b2f7b08227d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ported to meson and requires gmime3.
---
 pkgs/applications/video/xplayer/plparser.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/xplayer/plparser.nix b/pkgs/applications/video/xplayer/plparser.nix
index da3daa445f6a..c26bd06802f4 100644
--- a/pkgs/applications/video/xplayer/plparser.nix
+++ b/pkgs/applications/video/xplayer/plparser.nix
@@ -1,9 +1,10 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, intltool
+, meson
+, ninja
 , gobject-introspection
-, gmime
+, gmime3
 , libxml2
 , libsoup
 , pkg-config
@@ -11,23 +12,24 @@
 
 stdenv.mkDerivation rec {
   pname = "xplayer-plparser";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    sha256 = "1i7sld8am6b1wwbpfb18v7qp17vk2a5p8xcfds50yznr30lddsb2";
+    sha256 = "6GMKsIpyQdiyHPxrjWHAHvuCouJxrAcYPIo9u6TLOA4=";
   };
 
   nativeBuildInputs = [
-    intltool
+    meson
+    ninja
     pkg-config
     gobject-introspection
   ];
 
   buildInputs = [
-    gmime
+    gmime3
     libxml2
     libsoup
   ];
