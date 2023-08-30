From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.heudiconv: patch out versioningit build dependency
Date: Wed, 30 Aug 2023 04:33:30 +0000
Message-ID: <252264.patch.b2e140bcbff3@nixpkgs.nixlore.dev>
In-Reply-To: <252264@nixpkgs.nixlore.dev>
References: <252264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252264/commits/b2e140bcbff37b150bdbd91faf4398a36feeaaae
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/heudiconv/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
index 2928be6ede9a4..0dc0a5d5cd7c7 100644
--- a/pkgs/development/python-modules/heudiconv/default.nix
+++ b/pkgs/development/python-modules/heudiconv/default.nix
@@ -3,6 +3,8 @@
 , fetchPypi
 , pythonOlder
 , pytestCheckHook
+, setuptools
+, wheel
 , datalad
 , git
 , dcm2niix
@@ -23,9 +25,19 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-UUBRC6RToj4XVbJnxG+EKdue4NVpTAW31RNm9ieF1lU=";
+    hash = "sha256-UUBRC6RToj4XVbJnxG+EKdue4NVpTAW31RNm9ieF1lU=";
   };
 
+  postPatch = ''
+    # the package builds without versioningit
+    sed -i '/versioningit ~=/d' pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   propagatedBuildInputs = [
     nibabel
     pydicom
