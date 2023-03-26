From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.myst-nb: fix build
Date: Sun, 26 Mar 2023 01:06:33 +0000
Message-ID: <223173.patch.4d164b7d1c7a@nixpkgs.nixlore.dev>
In-Reply-To: <223173@nixpkgs.nixlore.dev>
References: <223173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223173/commits/4d164b7d1c7a3490cc9e7d574572fb2bf5107f81
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relax dependency on myst-parser
---
 pkgs/development/python-modules/myst-nb/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
index 4beda44ad340..871c882e5572 100644
--- a/pkgs/development/python-modules/myst-nb/default.nix
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -14,6 +14,7 @@
 , sphinx-togglebutton
 , typing-extensions
 , ipykernel
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -29,7 +30,10 @@ buildPythonPackage rec {
     hash = "sha256-FN9yXz4Ay17+9PhjvwwnNJDIxmLf7jntins3S/JWGTM=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [
+    flit-core
+    pythonRelaxDepsHook
+  ];
 
   propagatedBuildInputs = [
     importlib-metadata
@@ -45,6 +49,10 @@ buildPythonPackage rec {
     ipykernel
   ];
 
+  pythonRelaxDeps = [
+    "myst-parser"
+  ];
+
   pythonImportsCheck = [ "myst_nb" ];
 
   meta = with lib; {
