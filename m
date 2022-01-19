From: "Luca Fulchir" <luker@fenrirproject.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] pynut2: init at 2.1.2
Date: Wed, 19 Jan 2022 21:37:04 +0000
Message-ID: <155728.patch.9309a5aad9fb@nixpkgs.nixlore.dev>
In-Reply-To: <155728@nixpkgs.nixlore.dev>
References: <155728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155728/commits/9309a5aad9fb4affe3dfc9bd46b6e7c01cc41698
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests completely broken on source

Signed-off-by: Luca Fulchir <luker@fenrirproject.org>
---
 pkgs/development/python-modules/pynut2/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
index 11313dcadc69..a530007e91e0 100644
--- a/pkgs/development/python-modules/pynut2/default.nix
+++ b/pkgs/development/python-modules/pynut2/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , requests
+#, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -19,10 +20,12 @@ buildPythonPackage rec {
     requests
   ];
 
-  pythonImportsCheck = [ "pynut2.nut2" ];
+  # tests are completely broken, wrong imports and old api
+  #checkInputs = [
+  #  pytestCheckHook
+  #];
 
-  # tests are unmaintained and broken
-  doCheck = false;
+  pythonImportsCheck = [ "pynut2.nut2" ];
 
   meta = with lib; {
     description = "API overhaul of PyNUT, a Python library to allow communication with NUT (Network UPS Tools) servers.";
