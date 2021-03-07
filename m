From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/79] pythonPackages.hcloud: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:16 +0000
Message-ID: <115365.patch.44a316fc9c55@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/44a316fc9c55167f8f5707b35ccad2bdf42bcb57
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hcloud/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
index 8f9d69a8941d..be3bbecedf26 100644
--- a/pkgs/development/python-modules/hcloud/default.nix
+++ b/pkgs/development/python-modules/hcloud/default.nix
@@ -7,7 +7,7 @@
 , flake8
 , isort
 , mock
-, pytest
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -21,12 +21,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ future requests python-dateutil ];
 
-  checkInputs = [ flake8 isort mock pytest ];
+  checkInputs = [ flake8 isort mock pytestCheckHook ];
 
   # Skip integration tests since they require a separate external fake API endpoint.
-  checkPhase = ''
-    pytest --ignore=tests/integration
-  '';
+  disabledTestPaths = [
+    "tests/integration"
+  ];
 
   meta = with lib; {
     description = "Official Hetzner Cloud python library";
