From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pygments: 2.11.2 -> 2.12.0
Date: Wed, 04 May 2022 20:04:26 +0000
Message-ID: <171573.patch.bd9f3ec66441@nixpkgs.nixlore.dev>
In-Reply-To: <171573@nixpkgs.nixlore.dev>
References: <171573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171573/commits/bd9f3ec6644117d80fefe2790bb12ee757ca54c6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygments/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 6ab6cec42959..c8759a2fe056 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -10,12 +10,12 @@
 let pygments = buildPythonPackage
   rec {
     pname = "pygments";
-    version = "2.11.2";
+    version = "2.12.0";
 
     src = fetchPypi {
       pname = "Pygments";
       inherit version;
-      sha256 = "4e426f72023d88d03b2fa258de560726ce890ff3b630f88c21cbb8b2503b8c6a";
+      sha256 = "sha256-XrEWEY+WEv8e6JrJZDe7a0no8E2KE7UUuib2ICCOJus=";
     };
 
     propagatedBuildInputs = [
@@ -30,6 +30,11 @@ let pygments = buildPythonPackage
       wcag-contrast-ratio
     ];
 
+    disabledTestPaths = [
+      # 5 lines diff, including one nix store path in 20000+ lines
+      "tests/examplefiles/bash/ltmain.sh"
+    ];
+
     pythonImportsCheck = [ "pygments" ];
 
     passthru.tests = {
