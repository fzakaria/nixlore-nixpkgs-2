From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/79] pythonPackages.connexion: format
Date: Sun, 07 Mar 2021 21:01:01 +0000
Message-ID: <115365.patch.c53e3991284c@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/c53e3991284c3ff51b2cf53b8edf294e365ac0fc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/connexion/default.nix          | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
index 6b212be3bb7b..85d3b4bb32ff 100644
--- a/pkgs/development/python-modules/connexion/default.nix
+++ b/pkgs/development/python-modules/connexion/default.nix
@@ -4,7 +4,6 @@
 , glibcLocales
 , lib
 , pythonOlder
-
 , aiohttp
 , aiohttp-swagger
 , aiohttp-jinja2
@@ -51,9 +50,9 @@ buildPythonPackage rec {
     flask
     swagger-ui-bundle
   ]
-  ++ lib.optionals isPy3k [ aiohttp aiohttp-jinja2 aiohttp-swagger ujson pytest-aiohttp ]
-  ++ lib.optional (pythonOlder "3.7") glibcLocales
-  ;
+    ++ lib.optionals isPy3k [ aiohttp aiohttp-jinja2 aiohttp-swagger ujson pytest-aiohttp ]
+    ++ lib.optional (pythonOlder "3.7") glibcLocales;
+
   propagatedBuildInputs = [
     clickclick
     jsonschema
@@ -64,11 +63,9 @@ buildPythonPackage rec {
     openapi-spec-validator
     swagger-ui-bundle
     flask
-  ]
-  ++ lib.optional (pythonOlder "3.4") pathlib
-  ++ lib.optional (pythonOlder "3.6") typing
-  ++ lib.optionals isPy3k [ aiohttp aiohttp-jinja2 aiohttp-swagger ujson ]
-  ;
+  ] ++ lib.optional (pythonOlder "3.4") pathlib
+    ++ lib.optional (pythonOlder "3.6") typing
+    ++ lib.optionals isPy3k [ aiohttp aiohttp-jinja2 aiohttp-swagger ujson ];
 
   preConfigure = lib.optional (pythonOlder "3.7") ''
     export LANG=en_US.UTF-8
