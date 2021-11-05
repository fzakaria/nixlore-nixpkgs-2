From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khard: fix eval, add import check
Date: Fri, 05 Nov 2021 20:05:22 +0000
Message-ID: <144786.patch.6a584e15fb0d@nixpkgs.nixlore.dev>
In-Reply-To: <144786@nixpkgs.nixlore.dev>
References: <144786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144786/commits/6a584e15fb0de8397568322ccd14286848f8cc58
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khard/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index 2c596aaa8d49..f098cd6dbfb6 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -17,10 +17,9 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs; [
     atomicwrites
     configobj
-    vobject
     ruamel-yaml
-    ruamel_base
     unidecode
+    vobject
   ];
 
   postInstall = ''
@@ -32,6 +31,8 @@ python3.pkgs.buildPythonApplication rec {
     export COLUMNS=80
   '';
 
+  pythonImportsCheck = [ "khard" ];
+
   meta = {
     homepage = "https://github.com/scheibler/khard";
     description = "Console carddav client";
