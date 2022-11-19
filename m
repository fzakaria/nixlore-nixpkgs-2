From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyspnego: use optional-dependencies
Date: Sat, 19 Nov 2022 12:16:59 +0000
Message-ID: <201887.patch.eb9d6500ae12@nixpkgs.nixlore.dev>
In-Reply-To: <201887@nixpkgs.nixlore.dev>
References: <201887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201887/commits/eb9d6500ae1226c230b123f016cd09eac929810d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyspnego/default.nix       | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index a1f0163b5e8d..a26a375f0bc7 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -9,11 +9,13 @@
 , pytestCheckHook
 , pythonOlder
 , glibcLocales
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pyspnego";
   version = "0.5.3";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -24,13 +26,24 @@ buildPythonPackage rec {
     hash = "sha256-awlS1VHXj6n9Ee4qUI1x5tEdkMF/ZEr9NPKh4ICkv3g=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     cryptography
-    gssapi
-    krb5
-    ruamel-yaml
   ];
 
+  passthru.optional-dependencies = {
+    kerberos = [
+      gssapi
+      krb5
+    ];
+    yaml = [
+      ruamel-yaml
+    ];
+  };
+
   checkInputs = [
     glibcLocales
     pytest-mock
