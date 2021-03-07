From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/79] pythonPackages.nestedtext: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:35 +0000
Message-ID: <115365.patch.c9869ace1148@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/c9869ace114836be36d490c91f4291b9052e128a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nestedtext/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
index 1fbfde7b26a6..e1abe9b2e89b 100644
--- a/pkgs/development/python-modules/nestedtext/default.nix
+++ b/pkgs/development/python-modules/nestedtext/default.nix
@@ -1,4 +1,6 @@
-{ lib, buildPythonPackage, fetchFromGitHub
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
 , inform
 , pytestCheckHook
 , docopt
@@ -21,7 +23,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ inform ];
 
   checkInputs = [ pytestCheckHook docopt natsort voluptuous ];
-  pytestFlagsArray = [ "--ignore=build" ]; # Avoids an ImportMismatchError.
+  disabledTestPaths = [
+    # Avoids an ImportMismatchError.
+    "build"
+  ];
 
   meta = with lib; {
     description = "A human friendly data format";
