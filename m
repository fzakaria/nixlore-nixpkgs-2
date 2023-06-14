From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python38Packages.jsonschema: depend on pkgutil-resolve-name
Date: Wed, 14 Jun 2023 11:00:03 +0000
Message-ID: <237729.patch.0f574794a21a@nixpkgs.nixlore.dev>
In-Reply-To: <237729@nixpkgs.nixlore.dev>
References: <237729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237729/commits/0f574794a21a050a1d0ec28bc75663e569f7b7ff
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing dependency was making the build fail.

See https://github.com/python-jsonschema/jsonschema/blob/d35f2c258a8a4fed7533d73e9fe3f3ec36c579e8/pyproject.toml#L42

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../development/python-modules/jsonschema/default.nix |  2 ++
 .../python-modules/pkgutil-resolve-name/default.nix   | 11 +++++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index f60b693a8287..52bc89511d23 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -7,6 +7,7 @@
 , hatchling
 , importlib-metadata
 , importlib-resources
+, pkgutil-resolve-name
 , pyrsistent
 , pythonOlder
 , twisted
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ lib.optionals (pythonOlder "3.9") [
     importlib-resources
+    pkgutil-resolve-name
   ];
 
   passthru.optional-dependencies = {
diff --git a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
index 00b419ca7c19..79c5c209d07b 100644
--- a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
+++ b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
@@ -5,14 +5,17 @@
 , pythonOlder
 }:
 buildPythonPackage rec {
-  pname = "pkgutil_resolve_name";
+  pname = "pkgutil-resolve-name";
   version = "1.3.10";
+  format = "flit";
+
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "pkgutil_resolve_name";
+    inherit version;
     hash = "sha256-NX1snmp1VlPP14iTgXwIU682XdUeyX89NYqBk3O70XQ=";
   };
-  format = "flit";
-  disabled = pythonOlder "3.7";
 
   passthru.updateScript = nix-update-script { };
 
