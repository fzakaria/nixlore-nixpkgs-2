From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: regular pyproject build
Date: Mon, 21 Aug 2023 07:50:08 +0000
Message-ID: <250509.patch.d672d57b9b7a@nixpkgs.nixlore.dev>
In-Reply-To: <250509@nixpkgs.nixlore.dev>
References: <250509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250509/commits/d672d57b9b7ade6a19240bee1a5ae3ec64865053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 5f9e5017739d..e58a165f5cca 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -7,8 +7,6 @@
 , python
 , pythonOlder
 , buildPythonPackage
-, pypaBuildHook
-, pipInstallHook
 , cython
 , gfortran
 , meson-python
@@ -57,7 +55,7 @@ let
   '';
 in buildPythonPackage {
   inherit pname version;
-  format = "other";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "scipy";
@@ -87,8 +85,6 @@ in buildPythonPackage {
   '';
 
   nativeBuildInputs = [
-    pypaBuildHook
-    pipInstallHook
     cython
     gfortran
     meson-python
