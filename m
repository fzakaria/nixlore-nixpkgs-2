From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 26 Jun 2021 03:08:59 +0000
Message-ID: <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
In-Reply-To: <128166@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166/commits/0b99ed93f941d553c1d14d55a3c59708b445c701
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycritty/default.nix           | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
index 92934197dada..3e5f24290257 100644
--- a/pkgs/development/python-modules/pycritty/default.nix
+++ b/pkgs/development/python-modules/pycritty/default.nix
@@ -3,7 +3,6 @@
 buildPythonPackage rec {
   pname = "pycritty";
   version = "0.3.5";
-
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
@@ -11,19 +10,19 @@ buildPythonPackage rec {
     sha256 = "1lrmd4a1ps3h9z0pndfjfrd2qa7v3abd6np75fd2q2ffsqv7ar6x";
   };
 
-  # The package does not include any tests to run
-  doCheck = false;
-
-  pythonImportsCheck = [ "pycritty" ];
-
-  propagatedBuildInputs = [ pyyaml ];
-
   postPatch = ''
     # remove custom install
     substituteInPlace setup.py \
       --replace "'install': PostInstallHook," ""
   '';
 
+  propagatedBuildInputs = [ pyyaml ];
+
+  # The package does not include any tests to run
+  doCheck = false;
+
+  pythonImportsCheck = [ "pycritty" ];
+
   meta = with lib; {
     description = "A CLI tool for changing your alacritty configuration on the fly";
     homepage = "https://github.com/antoniosarosi/pycritty";
