From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Apply suggestions from code review
Date: Mon, 05 Jul 2021 17:06:27 +0000
Message-ID: <129344.patch.9819e0ac74e8@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/9819e0ac74e8e559ac3c4ec7c128b6dbaf76e0da
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pyinstaller/default.nix | 5 ++---
 pkgs/top-level/python-packages.nix                      | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
index 7f9f748eda37..e6e83e323f7c 100644
--- a/pkgs/development/python-modules/pyinstaller/default.nix
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -1,12 +1,11 @@
 { lib, fetchPypi, python3Packages }:
 
 python3Packages.buildPythonPackage rec {
-  pname = "PyInstaller";
+  pname = "pyinstaller";
   version = "4.3";
 
   src = fetchPypi {
-    pname = "pyinstaller";
-    inherit version;
+    inherit pname version;
     sha256 = "sha256-Xs+LvCMNcpinluUrt0W5Xu4Sh40UHxZFYSyZJG7NI/I=";
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad7caa535999..50f8f0e89c06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3856,6 +3856,7 @@ in {
   keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
 
   kerberos = callPackage ../development/python-modules/kerberos { };
+
   keyboard = callPackage ../development/python-modules/keyboard { };
 
   keyring = callPackage ../development/python-modules/keyring { };
