From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.certifi: 2020.12.5 -> 2021.05.30
Date: Sun, 06 Jun 2021 19:23:17 +0000
Message-ID: <125996.patch.4af78d9ddb1e@nixpkgs.nixlore.dev>
In-Reply-To: <125996@nixpkgs.nixlore.dev>
References: <125996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125996/commits/4af78d9ddb1e229694a5b80da8248c96dfbe549f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32e061be5275054fa6cc227d0ebaf76fd0288e02)
---
 pkgs/development/python-modules/certifi/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index eac32816caca..7ca69acb88d2 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -5,21 +5,21 @@
 
 buildPythonPackage rec {
   pname = "certifi";
-  version = "2020.12.5";
+  version = "2021.5.30";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "177mdbw0livdjvp17sz6wsfrc32838m9y59v871gpgv2888raj8s";
+    sha256 = "sha256-K792/UMpYBOLPvbdo93gVE8ny/hUbEWOYLrzcZF7qe4=";
   };
 
   pythonImportsCheck = [ "certifi" ];
 
   dontUseSetuptoolsCheck = true;
 
-  meta = {
+  meta = with lib; {
     homepage = "https://certifi.io/";
     description = "Python package for providing Mozilla's CA Bundle";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ koral ];
+    license = licenses.isc;
+    maintainers = with maintainers; [ koral ];
   };
 }
