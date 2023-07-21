From: "Andrey Petrov" <andrey.petrov@shazow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter: improve grammar update script
Date: Fri, 21 Jul 2023 18:27:52 +0000
Message-ID: <244696.patch.2ac8874f7d0c@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696/commits/2ac8874f7d0c5a10a001e07eb1ed086a8bd0d6ae
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch HEAD when releases earlier than MIN_TIMESTAMP are not available.

Lots of grammars don't have tagged releases that are compatible with the
latest neovim release. This fixes treesitter errors with new neovim.
---
 .../tools/parsing/tree-sitter/update_impl.py  | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index a53e1ee62c36..2d4d16fa2773 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -1,3 +1,4 @@
+from datetime import datetime
 from urllib.parse import quote
 import json
 import subprocess as sub
@@ -17,6 +18,15 @@ jsonArg: dict = json.loads(sys.argv[2])
 Args = Iterator[str]
 
 
+# Latest release from neovim https://api.github.com/repos/tree-sitter/tree-sitter-bash/releases/latest
+# TODO: Unhardcode this? Pass it in from nix?
+MIN_TIMESTAMP = "2023-05-29T11:24:38Z"
+
+
+def parse_timestamp(ts: str) -> datetime:
+    return datetime.strptime(ts, "%Y-%m-%dT%H:%M:%SZ")
+
+
 def log(msg: str) -> None:
     print(msg, file=sys.stderr)
 
@@ -87,7 +97,7 @@ def run_cmd(args: Args) -> bytes:
 Dir = str
 
 
-def fetchRepo() -> None:
+def fetchRepo(min_timestamp: str | None = None) -> None:
     """fetch the given repo and write its nix-prefetch output to the corresponding grammar json file"""
     match jsonArg:
         case {
@@ -104,7 +114,9 @@ def fetchRepo() -> None:
                 )
             )
             release: str
-            match curl_result(out):
+
+            res = curl_result(out)
+            match res:
                 case "not found":
                     if "branch" in jsonArg:
                         branch = jsonArg.get("branch")
@@ -115,6 +127,11 @@ def fetchRepo() -> None:
                         release = "HEAD"
                 case {"tag_name": tag_name}:
                     release = tag_name
+
+                    # Check whether the latest release is too old
+                    if min_timestamp and parse_timestamp(res["created_at"]) < parse_timestamp(min_timestamp):
+                        log(f"latest release of {orga}/{repo} is too old ({res['created_at'}), using HEAD")
+                        release = "HEAD"
                 case _:
                     sys.exit(f"git result for {orga}/{repo} did not have a `tag_name` field")
 
@@ -213,7 +230,7 @@ def fetchAndCheckTreeSitterRepos() -> None:
 
 match mode:
     case "fetch-repo":
-        fetchRepo()
+        fetchRepo(MIN_TIMESTAMP)
     case "fetch-and-check-tree-sitter-repos":
         fetchAndCheckTreeSitterRepos()
     case "print-all-grammars-nix-file":
