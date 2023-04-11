From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cardinal: 22.12 -> 23.02
Date: Tue, 11 Apr 2023 14:58:31 +0000
Message-ID: <225753.patch.6ccf79442106@nixpkgs.nixlore.dev>
In-Reply-To: <225753@nixpkgs.nixlore.dev>
References: <225753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225753/commits/6ccf7944210698b57371819148c4fbc64f9188e1
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cardinal/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
index 358c1f0e7900..1d218f1f11c8 100644
--- a/pkgs/applications/audio/cardinal/default.nix
+++ b/pkgs/applications/audio/cardinal/default.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , cmake
 , dbus
+, fftwFloat
 , file
 , freetype
 , jansson
@@ -27,12 +28,12 @@
 
 stdenv.mkDerivation rec {
   pname = "cardinal";
-  version = "22.12";
+  version = "23.02";
 
   src = fetchurl {
     url =
-      "https://github.com/DISTRHO/Cardinal/releases/download/${version}/cardinal+deps-${version}.tar.xz";
-    sha256 = "sha256-fyko5cWjBNNaw8qL9uyyRxW5MFXKmOsBoR5u05AWxWY=";
+      "https://github.com/DISTRHO/Cardinal/releases/download/${version}/cardinal-${version}+deps.tar.xz";
+    sha256 = "sha256-5vEWTkEXIMG/re7Ex+YKh+ETLDuc2nihTPpYSg5LdRo=";
   };
 
   prePatch = ''
@@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     dbus
+    fftwFloat
     freetype
     jansson
     libGL
