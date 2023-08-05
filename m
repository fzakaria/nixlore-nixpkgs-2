From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencv-mobile: init at 4.6.0-16
Date: Sat, 05 Aug 2023 11:41:41 +0000
Message-ID: <247327.patch.4d8c014e04ef@nixpkgs.nixlore.dev>
In-Reply-To: <247327@nixpkgs.nixlore.dev>
References: <247327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247327/commits/4d8c014e04ef78b78e3c01b33cd0144169838dc5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/opencv-mobile/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/libraries/opencv-mobile/default.nix

diff --git a/pkgs/development/libraries/opencv-mobile/default.nix b/pkgs/development/libraries/opencv-mobile/default.nix
new file mode 100644
index 000000000000..cfaf5ba49f20
--- /dev/null
+++ b/pkgs/development/libraries/opencv-mobile/default.nix
@@ -0,0 +1,62 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+
+let
+  opencvVer = "4.6.0";
+  patchVer = "16";
+
+  opencvSrc = fetchFromGitHub {
+    owner = "opencv";
+    repo = "opencv";
+    rev = opencvVer;
+    hash = "sha256-zPkMc6xEDZU5TlBH3LAzvB17XgocSPeHVMG/U6kfpxg=";
+  };
+
+  patchSrc = fetchFromGitHub {
+    owner = "nihui";
+    repo = "opencv-mobile";
+    rev = "v${patchVer}";
+    hash = "sha256-ijt3EoezUr9Pnh0FFHL7y1Or/ec63sgKds1p4Ob5Tcc=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencv-mobile";
+  version = "${opencvVer}-${patchVer}";
+
+  src = opencvSrc;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  postPatch = ''
+    patch -p1 -i ${patchSrc}/opencv-4.6.0-no-zlib.patch
+    truncate -s 0 cmake/OpenCVFindLibsGrfmt.cmake
+    rm -rf modules/gapi
+    rm -rf modules/highgui
+    cp -r ${patchSrc}/highgui modules/
+    chmod +w modules/highgui
+    patch -p1 -i ${patchSrc}/opencv-4.6.0-no-rtti.patch
+  '';
+
+  preConfigure = ''
+    cmakeFlags="`cat ${patchSrc}/opencv4_cmake_options.txt` $cmakeFlags"
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_opencv_world=OFF"
+  ];
+
+  meta = {
+    description = "The minimal opencv for Android, iOS, ARM Linux, Windows, Linux, MacOS, WebAssembly";
+    homepage = "https://github.com/nihui/opencv-mobile";
+    license = with lib.licenses; [ bsd3 asl20 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rewine ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c692e4b4ee9d..1df84240a589 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24025,6 +24025,8 @@ with pkgs;
 
   opencv = opencv4;
 
+  opencv-mobile = callPackage ../development/libraries/opencv-mobile { };
+
   imath = callPackage ../development/libraries/imath { };
 
   openexr = openexr_2;
