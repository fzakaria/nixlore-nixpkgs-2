From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.peewee-migrate: 1.6.6 -> 1.7.1
Date: Wed, 12 Apr 2023 08:55:30 +0000
Message-ID: <225866.patch.42699d053861@nixpkgs.nixlore.dev>
In-Reply-To: <225866@nixpkgs.nixlore.dev>
References: <225866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225866/commits/42699d0538617d582b39f1a522094ab5e1a8a17e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peewee-migrate/default.nix  | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/default.nix b/pkgs/development/python-modules/peewee-migrate/default.nix
index d86e447711c4..a143ddb8359c 100644
--- a/pkgs/development/python-modules/peewee-migrate/default.nix
+++ b/pkgs/development/python-modules/peewee-migrate/default.nix
@@ -3,8 +3,10 @@
 , fetchFromGitHub
 , pythonOlder
 
+# build-system
+, poetry-core
+
 # runtime
-, cached-property
 , click
 , peewee
 
@@ -15,25 +17,27 @@
 
 buildPythonPackage rec {
   pname = "peewee-migrate";
-  version = "1.6.6";
-  format = "setuptools";
+  version = "1.7.1";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "klen";
     repo = "peewee_migrate";
     rev = "refs/tags/${version}";
-    hash = "sha256-gUtxsvPj8pwzijia313d553j9U2LP5vKJHxVU1SqsV8=";
+    hash = "sha256-s7/Ev4nAKUr5OBgziETVCtjlxvBoeoZXriUBuAUi4eE=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
   postPatch = ''
-    sed -i '/addopts/d' setup.cfg
+    sed -i '/addopts/d' pyproject.toml
   '';
 
   propagatedBuildInputs = [
     peewee
     click
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    cached-property
   ];
 
   pythonImportsCheck = [
