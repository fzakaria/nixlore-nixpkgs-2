From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] tree-sitter/update: BINARIES -> ARGS.binaries
Date: Wed, 07 Sep 2022 01:21:37 +0000
Message-ID: <190083.patch.7ba7c5b9cb39@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/7ba7c5b9cb39173111dac9cee9d6307afeee4d30
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to pass more information in the next step, so binaries are just
one of multiple elements of the json value.

Generate a json file via `format` so that we get nicer
formatting (`lib.generators.toJSON` uses `builtins.toJSON` which does
not add any whitespace).
---
 .../tools/parsing/tree-sitter/update.nix       | 18 ++++++++++--------
 .../tools/parsing/tree-sitter/update_impl.py   |  3 ++-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index b9d4a0131633..a51208a5bfde 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -405,19 +405,21 @@ let
   '';
 
   # implementation of the fetching of repo information from github
-  fetchImpl = passBinaries "fetchImpl-wrapped" {
-      curl = "${curl}/bin/curl";
-      nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
-      inherit atomically-write;
+  fetchImpl = passArgs "fetchImpl-with-args" {
+      binaries = {
+        curl = "${curl}/bin/curl";
+        nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
+        inherit atomically-write;
+      };
     }
     (writers.writePython3 "fetchImpl" {
         flakeIgnore = ["E501"];
     } ./update_impl.py);
 
-  # Pass the given binaries to the command, in the BINARIES environment variable.
-  # The binaries are just an attrset from name to executable.
-  passBinaries = name: binAttrs: script: writeShellScript name ''
-    env BINARIES=${lib.escapeShellArg (lib.generators.toJSON {} binAttrs)} \
+  # Pass the given arguments to the command, in the ARGS environment variable.
+  # The arguments are just a json object that should be available in the script.
+  passArgs = name: argAttrs: script: writeShellScript name ''
+    env ARGS="$(< ${jsonFile "${name}-args" argAttrs})" \
       ${script} "$@"
   '';
 
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index 1e2edd0944b4..1bff7aac1abf 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -7,7 +7,8 @@ from typing import Iterator, Any, Literal
 
 debug: bool = True if os.environ.get("DEBUG", False) else False
 Bin = str
-bins: dict[str, Bin] = json.loads(os.environ["BINARIES"])
+args: dict[str, Any] = json.loads(os.environ["ARGS"])
+bins: dict[str, Bin] = args["binaries"]
 
 mode: str = sys.argv[1]
 jsonArg: dict = json.loads(sys.argv[2])
