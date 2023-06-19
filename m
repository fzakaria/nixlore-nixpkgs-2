From: "Shashwat Ganesh" <57328978+kknives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librealsense: Refactor postInstall for better clarity
Date: Mon, 19 Jun 2023 16:47:10 +0000
Message-ID: <238621.patch.85b87c5cc408@nixpkgs.nixlore.dev>
In-Reply-To: <238621@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621/commits/85b87c5cc408a3561c57d21c7bfb733d1f7f7f41
X-GitHub-Login: kknives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librealsense/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index cb7c64b57586..cfe7fb89bd56 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -78,11 +78,11 @@ stdenv.mkDerivation rec {
   # script does not do this, and it's questionable if intel knows it should be
   # done
   # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
-  postInstall = lib.optionalString enablePython  ''
-    cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
-  '' + ''
+  postInstall = ''
     substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
     --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  '' + lib.optionalString enablePython  ''
+    cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
   '';
 
   meta = with lib; {
