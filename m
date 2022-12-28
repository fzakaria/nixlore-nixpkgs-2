From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Wed, 28 Dec 2022 23:15:20 +0000
Message-ID: <168268.c1366976215@nixpkgs.nixlore.dev>
In-Reply-To: <168268@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#issuecomment-1366976215
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this PR which came handy for me. Due to the time it lay around, there were some small upstream changes which I reflected locally. Please find a patch below and feel free to apply it on top of your branch. It works fine for me after rebasing your PR's branch to the current master.
```
From ca0f1e9352d3840c9417eb0fda6f5ad4d841d232 Mon Sep 17 00:00:00 2001
From: Alvar Penning <post@0x21.biz>
Date: Thu, 29 Dec 2022 00:06:57 +0100
Subject: [PATCH] pythonPackages.quart: 0.18.0 -> 0.18.3

Next to the version bump, the order of the used python modules was
sorted alphabetically as they are present in the pyproject.toml file.
The description now also reflects the upstream's description.

https://github.com/pallets/quart/releases/tag/0.18.3
---
 .../python-modules/quart/default.nix          | 54 ++++++++++++-------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
index 934abbe5397..ed7e384a6e7 100644
--- a/pkgs/development/python-modules/quart/default.nix
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -1,23 +1,30 @@
 { lib
-, buildPythonPackage
 , fetchFromGitHub
+, buildPythonPackage
 , pythonOlder
-, click
+
 , aiofiles
-, werkzeug
-, jinja2
-, hypercorn
-, itsdangerous
 , blinker
+, click
+, hypercorn
 , hypothesis
-, pytestCheckHook
-, pytest-asyncio
+, importlib-metadata
+, itsdangerous
+, jinja2
+, markupsafe
+, mock
 , poetry-core
+, pydata-sphinx-theme
+, pytest-asyncio
+, pytestCheckHook
+, python-dotenv
+, typing-extensions
+, werkzeug
 }:

 buildPythonPackage rec {
   pname = "quart";
-  version = "0.18.0";
+  version = "0.18.3";
   disabled = pythonOlder "3.7";
   format = "pyproject";

@@ -25,7 +32,7 @@ buildPythonPackage rec {
     owner = "pallets";
     repo = pname;
     rev = version;
-    sha256 = "sha256-xpMvCOFoSpuit+KnLs3iWwneK++mLgjD7E6vTUUMwaU=";
+    sha256 = "sha256-aQM8kEhienBG+/zQQ8C/DKiDIMF3l9rq8HSAvg7wvLM=";
   };

   prePatch = ''
@@ -33,25 +40,36 @@ buildPythonPackage rec {
         --replace "--no-cov-on-fail" ""
   '';

-  propagatedBuildInputs = [ click aiofiles jinja2 hypercorn ];
+  propagatedBuildInputs = [
+    aiofiles
+    blinker
+    click
+    hypercorn
+    importlib-metadata
+    itsdangerous
+    jinja2
+    markupsafe
+    pydata-sphinx-theme
+    python-dotenv
+    typing-extensions
+    werkzeug
+  ];

   checkInputs = [
-    pytestCheckHook
     poetry-core
-    blinker
-    werkzeug
+
     hypothesis
-    itsdangerous
+    mock
     pytest-asyncio
+    pytestCheckHook
   ];

   pythonImportsCheck = [ "quart" ];

   meta = with lib; {
     homepage = "https://quart.palletsprojects.com/en/latest/";
-    description =
-      "ASGI web microframework, built as an asyncio alternative to Flask";
+    description = "A Python ASGI web microframework with the same API as Flask";
     license = licenses.mit;
-    maintainers = with maintainers; [ dgliwka ];
+    maintainers = with maintainers; [ dgliwka oxzi ];
   };
 }
--
2.38.1
```
