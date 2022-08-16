From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.markdown-it-py: fix linkify extra, switch to flit format
Date: Tue, 16 Aug 2022 22:41:12 +0000
Message-ID: <187032.patch.d51a388543d5@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032/commits/d51a388543d543bc1a16c791d70337d267829391
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linkify-it-py is on version 2.0.0, while markdown-it-py[linkify] which depends on linkify-it-py~=1.0
---
 .../python-modules/markdown-it-py/default.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index 38d92159f3b2..ae080559dc6f 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , commonmark
 , fetchFromGitHub
-, flit-core
 , linkify-it-py
 , markdown
 , mdurl
@@ -25,7 +24,7 @@
 buildPythonPackage rec {
   pname = "markdown-it-py";
   version = "2.2.0";
-  format = "pyproject";
+  format = "flit";
 
   disabled = pythonOlder "3.6";
 
@@ -36,9 +35,13 @@ buildPythonPackage rec {
     hash = "sha256-qdRU1BxczFDGoIEtl0ZMkKNn4p5tec8YuPt5ZwX5fYM=";
   };
 
-  nativeBuildInputs = [
-    flit-core
-  ];
+  # fix downstrem usage of markdown-it-py[linkify]
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace \
+        'linkify = ["linkify-it-py~=1.0"]' \
+        'linkify = ["linkify-it-py"]'
+  '';
 
   propagatedBuildInputs = [
     mdurl
