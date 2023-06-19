From: "Shashwat Ganesh" <57328978+kknives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librealsense: Fix bad include directories in cmake
Date: Mon, 19 Jun 2023 16:47:09 +0000
Message-ID: <238621.patch.ed463681f0c7@nixpkgs.nixlore.dev>
In-Reply-To: <238621@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621/commits/ed463681f0c79c8b98277e07843a57a2bc493d93
X-GitHub-Login: kknives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set $dev/include as the correct include directory in the cmake manifest.
---
 pkgs/development/libraries/librealsense/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 59bc2a056616..cb7c64b57586 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -80,6 +80,9 @@ stdenv.mkDerivation rec {
   # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
   postInstall = lib.optionalString enablePython  ''
     cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
+  '' + ''
+    substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
+    --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"
   '';
 
   meta = with lib; {
