From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capstone: 4.0.2 -> 5.0.1
Date: Sat, 02 Sep 2023 14:18:04 +0000
Message-ID: <252945.patch.bc873de054aa@nixpkgs.nixlore.dev>
In-Reply-To: <252945@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945/commits/bc873de054aa9cc6cfc00a2ade8c3b5eb72f678e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/capstone/default.nix            | 22 ++++++++++++++-----
 .../python-modules/capstone/default.nix       |  4 ++++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
index ff33c7bd0979d..7920e35f52783 100644
--- a/pkgs/development/libraries/capstone/default.nix
+++ b/pkgs/development/libraries/capstone/default.nix
@@ -3,25 +3,37 @@
 , cmake
 , fetchFromGitHub
 , fixDarwinDylibNames
+, static ? stdenv.hostPlatform.isStatic
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "capstone";
-  version = "4.0.2";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "aquynh";
     repo = "capstone";
-    rev = version;
-    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
+    rev = finalAttrs.finalPackage.version;
+    sha256 = "sha256-kKmL5sae9ruWGu1gas1mel9qM52qQOD+zLj8cRE3isg=";
   };
 
+  # can remove once upstream get their own version right
+  postPatch = ''
+    sed -E -i 's/^(\s+VERSION )[0-9.]+/\1${finalAttrs.version}/' CMakeLists.txt
+  '';
+
   nativeBuildInputs = [
     cmake
   ] ++ lib.optionals stdenv.isDarwin [
     fixDarwinDylibNames
   ];
 
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
+    "-DCAPSTONE_BUILD_CSTOOL=ON"
+    "-DCAPSTONE_BUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
+  ];
+
   doCheck = true;
 
   meta = {
@@ -32,4 +44,4 @@ stdenv.mkDerivation rec {
     mainProgram = "cstool";
     platforms   = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
index 55503c9f6205c..7b6a2d1d22026 100644
--- a/pkgs/development/python-modules/capstone/default.nix
+++ b/pkgs/development/python-modules/capstone/default.nix
@@ -17,6 +17,10 @@ buildPythonPackage rec {
     ln -s ${capstone}/lib/libcapstone${stdenv.targetPlatform.extensions.sharedLibrary} prebuilt/
     ln -s ${capstone}/lib/libcapstone.a prebuilt/
     substituteInPlace setup.py --replace manylinux1 manylinux2014
+
+    # Doesn't actually need static lib and it's painful to get cmake
+    # to build both at the same time - stop it insisting on finding this
+    substituteInPlace setup.py --replace 'STATIC_LIBRARY_FILE = ' 'STATIC_LIBRARY_FILE = None #'
   '';
 
   # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
