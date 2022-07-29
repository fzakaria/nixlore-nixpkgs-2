From: "nikstur" <61635709+nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.plantuml-markdown: apply suggestions from code review
Date: Fri, 29 Jul 2022 11:14:24 +0000
Message-ID: <183637.patch.b50b76211f9c@nixpkgs.nixlore.dev>
In-Reply-To: <183637@nixpkgs.nixlore.dev>
References: <183637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183637/commits/b50b76211f9c66c25597a48852911ba7bd52e125
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/plantuml-markdown/default.nix           | 7 ++-----
 pkgs/top-level/python-packages.nix                         | 4 +++-
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/plantuml-markdown/default.nix b/pkgs/development/python-modules/plantuml-markdown/default.nix
index 9119dd810ad2..b33f43ef9357 100644
--- a/pkgs/development/python-modules/plantuml-markdown/default.nix
+++ b/pkgs/development/python-modules/plantuml-markdown/default.nix
@@ -1,12 +1,10 @@
 { buildPythonPackage
 , fetchFromGitHub
 , lib
-  # Runtime dependencies
-, pkgs # for pkgs.plantuml
+, plantuml
 , markdown
 , requests
 , six
-  # Test dependencies
 , runCommand
 , writeText
 , plantuml-markdown
@@ -26,14 +24,13 @@ buildPythonPackage {
   };
 
   propagatedBuildInputs = [
-    pkgs.plantuml
+    plantuml
     markdown
     requests
     six
   ];
 
   # The package uses a custom script that downloads a certain version of plantuml for testing.
-  # It also uses the unittest module so failing tests cannot be easily disabled.
   doCheck = false;
 
   pythonImportsCheck = [ "plantuml_markdown" ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc4e67734978..b3218e9d6b40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6775,7 +6775,9 @@ in {
 
   plantuml = callPackage ../development/python-modules/plantuml { };
 
-  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown { };
+  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown { 
+    inherit (pkgs) plantuml;
+  };
 
   plaster = callPackage ../development/python-modules/plaster { };
 
