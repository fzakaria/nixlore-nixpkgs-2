From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] tree-sitter/update: Move json file output to python
Date: Wed, 07 Sep 2022 01:21:36 +0000
Message-ID: <190083.patch.afa8cffa5a1c@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/afa8cffa5a1c9d54e8617c1202ddbe06a37d47a2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the second-to-last use of jq from the shell script.
---
 .../tools/parsing/tree-sitter/update.nix      | 12 +++--
 .../tools/parsing/tree-sitter/update_impl.py  | 51 +++++++++++++------
 2 files changed, 44 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 83a1cecc6aab..b9d4a0131633 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -408,6 +408,7 @@ let
   fetchImpl = passBinaries "fetchImpl-wrapped" {
       curl = "${curl}/bin/curl";
       nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
+      inherit atomically-write;
     }
     (writers.writePython3 "fetchImpl" {
         flakeIgnore = ["E501"];
@@ -434,6 +435,7 @@ let
   '';
 
   outputDir = "${toString ./.}/grammars";
+
   update-all-grammars = writeShellScript "update-all-grammars.sh" ''
     set -euo pipefail
     echo "fetching list of grammars" 1>&2
@@ -445,11 +447,15 @@ let
     ${forEachParallel
         "repos-to-fetch"
         (writeShellScript "fetch-repo" ''
-          ${atomically-write} \
-            "${outputDir}/$(jq --raw-output --null-input '$ARGS.positional[0].name' --jsonargs "$1").json" \
             ${fetchImpl} fetch-repo "$1"
         '')
-        (lib.mapAttrsToList (name: attrs: attrs // { inherit name; }) allGrammars)
+        (lib.mapAttrsToList
+          (nixRepoAttrName: attrs: attrs // {
+            inherit
+              nixRepoAttrName
+              outputDir;
+          })
+          allGrammars)
     }
     ${atomically-write} \
       "${outputDir}/default.nix" \
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index 809651636fdd..1e2edd0944b4 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -3,7 +3,7 @@ import json
 import subprocess as sub
 import os
 import sys
-from typing import Generator, Any, Literal
+from typing import Iterator, Any, Literal
 
 debug: bool = True if os.environ.get("DEBUG", False) else False
 Bin = str
@@ -12,11 +12,12 @@ bins: dict[str, Bin] = json.loads(os.environ["BINARIES"])
 mode: str = sys.argv[1]
 jsonArg: dict = json.loads(sys.argv[2])
 
-Args = Generator[str, None, None]
+Args = Iterator[str]
 
 
 def curl_github_args(token: str | None, url: str) -> Args:
     """Query the github API via curl"""
+    yield bins["curl"]
     if not debug:
         yield "--silent"
     # follow redirects
@@ -43,6 +44,7 @@ def curl_result(output: bytes) -> Any | Literal["not found"]:
 
 def nix_prefetch_git_args(url: str, version_rev: str) -> Args:
     """Prefetch a git repository"""
+    yield bins["nix-prefetch-git"]
     if not debug:
         yield "--quiet"
     yield "--no-deepClone"
@@ -52,21 +54,33 @@ def nix_prefetch_git_args(url: str, version_rev: str) -> Args:
     yield version_rev
 
 
-def run_bin(cmd: str, args: Args) -> bytes:
-    bin: Bin = bins[cmd]
-    all = [bin] + list(args)
+def run_cmd(args: Args) -> bytes:
+    all = list(args)
     if debug:
         print(all, file=sys.stderr)
     return sub.check_output(all)
 
 
+Dir = str
+
+
+def atomically_write_args(to: Dir, cmd: Args) -> Args:
+    yield bins["atomically-write"]
+    yield to
+    yield from cmd
+
+
 def fetchRepo() -> None:
-    """fetch the given repo and print its nix-prefetch output to stdout"""
+    """fetch the given repo and write its nix-prefetch output to the corresponding grammar json file"""
     match jsonArg:
-        case {"orga": orga, "repo": repo}:
+        case {
+            "orga": orga,
+            "repo": repo,
+            "outputDir": outputDir,
+            "nixRepoAttrName": nixRepoAttrName,
+        }:
             token: str | None = os.environ.get("GITHUB_TOKEN", None)
-            out = run_bin(
-                "curl",
+            out = run_cmd(
                 curl_github_args(
                     token,
                     url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
@@ -84,11 +98,17 @@ def fetchRepo() -> None:
                     sys.exit(f"git result for {orga}/{repo} did not have a `tag_name` field")
 
             print(f"Fetching latest release ({release}) of {orga}/{repo} …", file=sys.stderr)
-            res = run_bin(
-                "nix-prefetch-git",
-                nix_prefetch_git_args(
-                    url=f"https://github.com/{quote(orga)}/{quote(repo)}",
-                    version_rev=release
+            res = run_cmd(
+                atomically_write_args(
+                    os.path.join(
+                        outputDir,
+                        f"{nixRepoAttrName}.json"
+                    ),
+                    nix_prefetch_git_args(
+                        url=f"https://github.com/{quote(orga)}/{quote(repo)}",
+                        version_rev=release
+
+                    )
                 )
             )
             sys.stdout.buffer.write(res)
@@ -101,8 +121,7 @@ def fetchOrgaLatestRepos() -> None:
     match jsonArg:
         case {"orga": orga}:
             token: str | None = os.environ.get("GITHUB_TOKEN", None)
-            out = run_bin(
-                "curl",
+            out = run_cmd(
                 curl_github_args(
                     token,
                     url=f"https://api.github.com/orgs/{quote(orga)}/repos?per_page=100"
