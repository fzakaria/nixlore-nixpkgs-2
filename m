From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.semver: 2.10.2 -> 2.13.0
Date: Sun, 07 Mar 2021 19:48:02 +0000
Message-ID: <115354.patch.b0bf039676a9@nixpkgs.nixlore.dev>
In-Reply-To: <115354@nixpkgs.nixlore.dev>
References: <115354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115354/commits/b0bf039676a94e3015cd3bdf9e602b399236f926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semver/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/semver/default.nix b/pkgs/development/python-modules/semver/default.nix
index c281a6d6b0da..ac0bd6500d7a 100644
--- a/pkgs/development/python-modules/semver/default.nix
+++ b/pkgs/development/python-modules/semver/default.nix
@@ -7,20 +7,24 @@
 
 buildPythonPackage rec {
   pname = "semver";
-  version = "2.10.2";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "python-semver";
     repo = "python-semver";
     rev = version;
-    sha256 = "0yxjmcgk5iwp53l9z1cg0ajrj18i09ircs11ifpdrggzm8n1blf3";
+    sha256 = "sha256-IWTo/P9JRxBQlhtcH3JMJZZrwAA8EALF4dtHajWUc4w=";
   };
 
-  preCheck = "rm -rf dist"; # confuses source vs dist imports in pytest
+  # confuses source vs dist imports in pytest
+  preCheck = ''
+    rm -r dist
+  '';
+
   checkInputs = [ pytestCheckHook pytestcov ];
 
   meta = with lib; {
-    description = "Python package to work with Semantic Versioning (http://semver.org/)";
+    description = "Python package to work with Semantic Versioning";
     homepage = "https://python-semver.readthedocs.io/en/latest/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ np ];
