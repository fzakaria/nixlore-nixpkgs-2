From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jmp: unstable-2021-10-03 -> 0.0.4
Date: Thu, 22 Jun 2023 06:53:22 +0000
Message-ID: <239123.patch.b3854c0e0da6@nixpkgs.nixlore.dev>
In-Reply-To: <239123@nixpkgs.nixlore.dev>
References: <239123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239123/commits/b3854c0e0da68772a09637d9b09820e8f556f420
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jmp/default.nix            | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
index d45c68462372..cf36a7706122 100644
--- a/pkgs/development/python-modules/jmp/default.nix
+++ b/pkgs/development/python-modules/jmp/default.nix
@@ -1,5 +1,6 @@
 { buildPythonPackage
 , fetchFromGitHub
+, numpy
 , jax
 , jaxlib
 , lib
@@ -8,31 +9,37 @@
 
 buildPythonPackage rec {
   pname = "jmp";
-  # As of 2022-01-01, the latest stable version (0.0.2) fails tests with recent JAX versions,
-  # IIUC it's fixed in https://github.com/deepmind/jmp/commit/4969392f618d7733b265677143d8c81e44085867
-  version = "unstable-2021-10-03";
+  version = "0.0.4";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = pname;
-    rev = "260e5ba01f46b10c579a61393e6c7e546aeae93e";
-    hash = "sha256-BTHy/jNf6LeV+x3GTI9MDBWLK6A5z2Z1TQyBkHMTeuE=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+PefZU1209vvf1SfF8DXiTvKYEnZ4y8iiIr8yKikx9Y=";
   };
 
-  # Wheel requires only `numpy`, but the import needs `jax`.
   propagatedBuildInputs = [
-    jax
+    numpy
   ];
 
+  passthru.optional-dependencies = {
+    jax = [
+      jax
+      jaxlib
+    ];
+  };
+
   pythonImportsCheck = [
     "jmp"
   ];
 
   nativeCheckInputs = [
-    jaxlib
     pytestCheckHook
   ];
 
+  checkInputs = passthru.optional-dependencies.jax;
+
   meta = with lib; {
     description = "This library implements support for mixed precision training in JAX.";
     homepage = "https://github.com/deepmind/jmp";
