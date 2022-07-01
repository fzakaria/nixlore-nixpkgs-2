From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python310Packages.skia-pathops: fix build on darwin
Date: Fri, 01 Jul 2022 05:28:05 +0000
Message-ID: <179773.patch.9d144953c4f7@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/9d144953c4f77c3b83c08eaf47bc3a51067e1134
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skia-pathops/default.nix | 9 ++++++++-
 pkgs/top-level/python-packages.nix                       | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index 53d1fb1227d7..82f13876ac0e 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , cython
 , ninja
@@ -7,6 +8,9 @@
 , fetchPypi
 , gn
 , pytestCheckHook
+, xcodebuild
+, ApplicationServices
+, OpenGL
 }:
 
 buildPythonPackage rec {
@@ -26,7 +30,10 @@ buildPythonPackage rec {
         'build_cmd = [sys.executable, build_skia_py, "--no-fetch-gn", "--no-virtualenv", "--gn-path", "${gn}/bin/gn", build_dir]'
   '';
 
-  nativeBuildInputs = [ cython ninja setuptools-scm ];
+  nativeBuildInputs = [ cython ninja setuptools-scm ]
+    ++ lib.optionals stdenv.isDarwin [ xcodebuild ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ ApplicationServices OpenGL ];
 
   propagatedBuildInputs = [ setuptools ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index beca93e79715..43dc7df9fb22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3262,7 +3262,9 @@ in {
 
   fontmake = callPackage ../development/python-modules/fontmake { };
 
-  skia-pathops = callPackage ../development/python-modules/skia-pathops { };
+  skia-pathops = callPackage ../development/python-modules/skia-pathops {
+    inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices OpenGL;
+  };
 
   openstep-plist = callPackage ../development/python-modules/openstep-plist { };
 
