From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyunifiprotect: handle optional dependencies
Date: Sat, 04 Jun 2022 11:00:50 +0000
Message-ID: <176226.patch.a9853d7a0a20@nixpkgs.nixlore.dev>
In-Reply-To: <176226@nixpkgs.nixlore.dev>
References: <176226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176226/commits/a9853d7a0a201828413c4e354bfdfc099ba62c07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyunifiprotect/default.nix      | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index e94e58d389f4..ed8621bcf3f5 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -3,6 +3,7 @@
 , aioshutil
 , buildPythonPackage
 , fetchFromGitHub
+, ipython
 , packaging
 , pillow
 , poetry-core
@@ -17,6 +18,7 @@
 , python-dotenv
 , pythonOlder
 , pytz
+, termcolor
 , typer
 }:
 
@@ -41,11 +43,18 @@ buildPythonPackage rec {
     pillow
     pydantic
     pyjwt
-    python-dotenv
     pytz
     typer
   ];
 
+  passthru.optional-dependencies = {
+    shell = [
+      ipython
+      python-dotenv
+      termcolor
+    ];
+  };
+
   checkInputs = [
     pytest-aiohttp
     pytest-asyncio
@@ -56,9 +65,6 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    # https://github.com/briis/pyunifiprotect/pull/176
-    substituteInPlace setup.cfg \
-      --replace "asyncio" "aiohttp"
     substituteInPlace pyproject.toml \
       --replace "--cov=pyunifiprotect --cov-append" ""
   '';
