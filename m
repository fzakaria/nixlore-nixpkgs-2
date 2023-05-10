From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.pomegranate: 1.0.0 -> 1.0.3
Date: Wed, 10 May 2023 17:31:31 +0000
Message-ID: <231118.patch.f72734a16dd8@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118/commits/f72734a16dd8746b13ca7c00ce3481fd43a86217
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pomegranate/default.nix           | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 6fa8716751b3..929f28547f1d 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "1.0.0";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "jmschrei";
-    rev = "v${version}";
-    hash = "sha256-EnxKlRRfsOIDLAhYOq7bUSbI/NvPoSyYCZ9D5VCXFGQ=";
+    rev = "f8ed453337fae6b44eddcbfe0d1031d33d8bea76";
+    hash = "sha256-OdXLP/GpBqY28q3tcIfJRQ+nI82BfBwjLfCm1hIjw8U=";
   };
 
   propagatedBuildInputs = [
@@ -39,14 +39,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # These tests seem to be broken as of 1.0.0
+  # These tests seem to be broken as of 1.0.1
   disabledTests = [
     "sample"
-    "test_learn_structure_chow_liu"
-    "test_learn_structure_exact"
-    "test_categorical_chow_liu"
     "test_categorical_exact"
-    "test_categorical_learn_structure"
   ];
 
   pythonImportsCheck = [
