From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.scooby: 0.7.1 -> 0.7.2
Date: Wed, 03 May 2023 13:42:37 +0000
Message-ID: <229675.patch.01986b07f43a@nixpkgs.nixlore.dev>
In-Reply-To: <229675@nixpkgs.nixlore.dev>
References: <229675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229675/commits/01986b07f43a12bd0396bd81876f5a8a664ebcc5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scooby/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/scooby/default.nix b/pkgs/development/python-modules/scooby/default.nix
index ba9049e3ac7a..e4e6719a6741 100644
--- a/pkgs/development/python-modules/scooby/default.nix
+++ b/pkgs/development/python-modules/scooby/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "scooby";
-  version = "0.7.1";
+  version = "0.7.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,16 +22,9 @@ buildPythonPackage rec {
     owner = "banesullivan";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-wKbCIA6Xp+VYhcQ5ZpHo5usB+ksnMAJyv5naBvl4Cxo=";
+    hash = "sha256-eY8Ysc20Q1OHKb/LU+4gqnSgNfHCytjOnnvB24EfQto=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "python_requires='>=3.7.*'" "python_requires='>=3.7'"
-  '';
-
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -45,6 +38,8 @@ buildPythonPackage rec {
     scipy
   ];
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   preCheck = ''
     export PATH="$PATH:$out/bin";
   '';
