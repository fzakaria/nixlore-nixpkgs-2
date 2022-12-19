From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.tpm2-pytss: add changelog to meta
Date: Mon, 19 Dec 2022 09:15:32 +0000
Message-ID: <206826.patch.07589a631c15@nixpkgs.nixlore.dev>
In-Reply-To: <206826@nixpkgs.nixlore.dev>
References: <206826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206826/commits/07589a631c1556399c55bff3d651ad682a0747da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/tpm2-pytss/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 947a26f4c8df..0f67fe231a33 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -19,16 +19,18 @@
 buildPythonPackage rec {
   pname = "tpm2-pytss";
   version = "2.0.0";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-iN5ePKMnYh1VzGbKtwdIx1tG74T+8ax/AqDGgermr90=";
+    hash = "sha256-iN5ePKMnYh1VzGbKtwdIx1tG74T+8ax/AqDGgermr90=";
   };
 
   nativeBuildInputs = [
     cffi
-    pkgconfig # this is the python module
+    pkgconfig # this is the Python module
     pkg-config # this is the actual pkg-config tool
     setuptools-scm
   ];
@@ -52,10 +54,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "tpm2_pytss" ];
+  pythonImportsCheck = [
+    "tpm2_pytss"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/tpm2-software/tpm2-pytss";
+    changelog = "https://github.com/tpm2-software/tpm2-pytss/blob/${version}/CHANGELOG.md";
     description = "TPM2 TSS Python bindings for Enhanced System API (ESYS)";
     license = licenses.bsd2;
     maintainers = with maintainers; [ baloo ];
