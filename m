From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fuse-7z-ng: unstable-2014-06-08 -> unstable-2018-07-20
Date: Sat, 09 Jul 2022 09:27:16 +0000
Message-ID: <180831.patch.cf4c838645dd@nixpkgs.nixlore.dev>
In-Reply-To: <180831@nixpkgs.nixlore.dev>
References: <180831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180831/commits/cf4c838645dd922ab41816fff71d51e4ce91869c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuse-7z-ng/default.nix | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/fuse-7z-ng/default.nix b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
index 3efca6553a22..b673662ed562 100644
--- a/pkgs/tools/filesystems/fuse-7z-ng/default.nix
+++ b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
@@ -1,22 +1,31 @@
-{ lib, stdenv, fetchFromGitHub, fuse, p7zip, autoconf, automake, pkg-config, makeWrapper }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fuse
+, p7zip
+, cmake
+, pkg-config
+, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "fuse-7z-ng";
-  version = "unstable-2014-06-08";
+  version = "unstable-2018-07-20";
 
   src = fetchFromGitHub {
     owner = "kedazo";
     repo = pname;
-    rev = "eb5efb1f304c2b7bc2e0389ba06c9bf2ac4b932c";
-    sha256 = "17v1gcmg5q661b047zxjar735i4d3508dimw1x3z1pk4d1zjhp3x";
+    rev = "7b28cbdba1c2b51cbe3f4521336a1e833bf9cb97";
+    sha256 = "sha256-oNljJTTZuO5XgbUwsiKlkoyf0S7AJglKU8fUBeUoyaQ=";
   };
 
-  nativeBuildInputs = [ pkg-config makeWrapper autoconf automake ];
+  nativeBuildInputs = [ pkg-config makeWrapper cmake ];
+
   buildInputs = [ fuse ];
 
-  preConfigure = "./autogen.sh";
+  #preConfigure = "./autogen.sh";
 
   libs = lib.makeLibraryPath [ p7zip ]; # 'cause 7z.so is loaded manually
+
   postInstall = ''
     wrapProgram $out/bin/${pname} --suffix LD_LIBRARY_PATH : "${libs}/p7zip"
 
@@ -35,5 +44,6 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.linux;
     license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
   };
 }
