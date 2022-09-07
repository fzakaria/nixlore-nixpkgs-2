From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] tree-sitter/update: ARGLIB_JSON -> BINARIES, factor out wrapper
Date: Wed, 07 Sep 2022 01:21:35 +0000
Message-ID: <190083.patch.5992c2169744@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/5992c216974412b8c8b992e8c1515c1ad52204f2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arglib is a term I coined for passing arguments as structured
environment variable, but in this case it’s probably easier to
understand if we just call it `BINARIES`.

Factors out the code that passes the environment to another script.
---
 .../tools/parsing/tree-sitter/update.nix        | 17 +++++++++++------
 .../tools/parsing/tree-sitter/update_impl.py    |  2 +-
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index ccb81a3f94b6..83a1cecc6aab 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -405,14 +405,19 @@ let
   '';
 
   # implementation of the fetching of repo information from github
-  fetchImpl = writeShellScript "fetchImpl-wrapped" ''
-    env ARGLIB_JSON=${lib.escapeShellArg (lib.generators.toJSON {} {
+  fetchImpl = passBinaries "fetchImpl-wrapped" {
       curl = "${curl}/bin/curl";
       nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
-    })} \
-      ${writers.writePython3 "fetchImpl" {
-          flakeIgnore = ["E501"];
-        } ./update_impl.py} "$@"
+    }
+    (writers.writePython3 "fetchImpl" {
+        flakeIgnore = ["E501"];
+    } ./update_impl.py);
+
+  # Pass the given binaries to the command, in the BINARIES environment variable.
+  # The binaries are just an attrset from name to executable.
+  passBinaries = name: binAttrs: script: writeShellScript name ''
+    env BINARIES=${lib.escapeShellArg (lib.generators.toJSON {} binAttrs)} \
+      ${script} "$@"
   '';
 
   foreachSh = attrs: f:
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index 8c9351c433cd..809651636fdd 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -7,7 +7,7 @@ from typing import Generator, Any, Literal
 
 debug: bool = True if os.environ.get("DEBUG", False) else False
 Bin = str
-bins: dict[str, Bin] = json.loads(os.environ['ARGLIB_JSON'])
+bins: dict[str, Bin] = json.loads(os.environ["BINARIES"])
 
 mode: str = sys.argv[1]
 jsonArg: dict = json.loads(sys.argv[2])
