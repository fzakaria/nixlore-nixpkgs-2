From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ansible-lint: 6.0.2 -> 6.1.0
Date: Wed, 11 May 2022 12:29:34 +0000
Message-ID: <172564.patch.358b2ca07003@nixpkgs.nixlore.dev>
In-Reply-To: <172564@nixpkgs.nixlore.dev>
References: <172564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172564/commits/358b2ca070037d63ef9cf8b74761a14e05a07741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 37538088b226..870b058bd305 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -6,6 +6,7 @@
 , ansible-core
 , enrich
 , flaky
+, jsonschema
 , pyyaml
 , rich
 , ruamel-yaml
@@ -18,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "ansible-lint";
-  version = "6.0.2";
+  version = "6.1.0";
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-tTm8ItE+beDMLiV1jh0osrwBVhpBSuN87aNwi1oqee0=";
+    sha256 = "sha256-NEkSQNPlQF7uJkcfOgCrDVRyTrYKNZ4kJIZKVE5gl9Q=";
   };
 
   postPatch = ''
@@ -41,6 +42,7 @@ buildPythonPackage rec {
     ansible-compat
     ansible-core
     enrich
+    jsonschema
     pyyaml
     rich
     ruamel-yaml
@@ -90,7 +92,7 @@ buildPythonPackage rec {
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-core ]}" ];
 
   meta = with lib; {
-    homepage = "https://github.com/ansible-community/ansible-lint";
+    homepage = "https://github.com/ansible/ansible-lint";
     description = "Best practices checker for Ansible";
     license = licenses.mit;
     maintainers = with maintainers; [ sengaya SuperSandro2000 ];
