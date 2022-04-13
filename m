From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.rapidfuzz: 2.0.2 -> 2.0.8
Date: Wed, 13 Apr 2022 21:32:15 +0000
Message-ID: <168547.patch.72b19dba93f0@nixpkgs.nixlore.dev>
In-Reply-To: <168547@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547/commits/72b19dba93f0ff6db069bae2740e0cc03cba8fb9
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rapidfuzz/default.nix       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index bdd56e4fdc7b..5128f5188d46 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -7,6 +7,7 @@
 , scikit-build
 , python
 , numpy
+, rapidfuzz-capi
 , hypothesis
 , pandas
 , pytestCheckHook
@@ -14,16 +15,17 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "2.0.2";
+  version = "2.0.8";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
-    repo = "RapidFuzz";
+    repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-4gUh1GM5u1LuHAkMLz2iEpZDQvviAXenDbiOBE6cgjU=";
+    sha256 = "sha256-LA4UpP3jFcVZTYKuq8aBvfGgEhyOLeCUsUXEgSnwb94=";
   };
 
   nativeBuildInputs = [
@@ -32,12 +34,22 @@ buildPythonPackage rec {
     scikit-build
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "==" ">=" \
+      --replace "Cython==3.0.0a10" "Cython>=0.29.0" \
+      --replace "scikit-build>=0.13.0" "scikit-build>=0.12.0"
+  '';
+
+  dontUseCmakeConfigure = true;
+
   cmakeFlags = [
     "-DCMAKE_MODULE_PATH=${scikit-build}/${python.sitePackages}/skbuild/resources/cmake"
   ];
 
   propagatedBuildInputs = [
     numpy
+    rapidfuzz-capi
   ];
 
   checkInputs = [
