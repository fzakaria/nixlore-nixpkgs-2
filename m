From: "Break Yang" <breakds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pudb 2020.1 -> 2021.1
Date: Tue, 20 Jul 2021 18:50:11 +0000
Message-ID: <130842.patch.986a16c6c077@nixpkgs.nixlore.dev>
In-Reply-To: <130842@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842/commits/986a16c6c077424689aba307f0f2614783c368d1
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade python package pudb to 2021.1, its latest version
---
 pkgs/development/python-modules/pudb/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
index af653f260cd3..adecf50d77a1 100644
--- a/pkgs/development/python-modules/pudb/default.nix
+++ b/pkgs/development/python-modules/pudb/default.nix
@@ -3,27 +3,30 @@
 , fetchPypi
 , pygments
 , urwid
+, urwid-readline
+, jedi
 , isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "pudb";
-  version = "2020.1";
+  version = "2021.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2ef23d3371439f13fffbe7f8b9fc180a19d4183dc9cab204d878d7c7766464bf";
+    sha256 = "sha256-MJ7oK0Wg/8oLxMf1If0+NXWJx2TzOb353Ku3rUBpLW4=";
   };
 
-  propagatedBuildInputs = [ pygments urwid ];
+  propagatedBuildInputs = [ pygments urwid urwid-readline jedi ];
 
   # Tests fail on python 3 due to writes to the read-only home directory
   doCheck = !isPy3k;
 
+  pythonImportsCheck = [ "pudb" ];
+
   meta = with lib; {
     description = "A full-screen, console-based Python debugger";
     license = licenses.mit;
     platforms = platforms.all;
   };
-
 }
