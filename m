From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] tree-sitter/update: prepare adding support for gitlab repos
Date: Mon, 07 Nov 2022 14:16:08 +0000
Message-ID: <200028.patch.c59357b0d22e@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/c59357b0d22ed9d37eb767e15eefcfd1fa845df2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to be able to download tree-sitter grammars from other
platforms. The first, easiest target is gitlab.
Gitlab uses a `projectId` instead of orga/repo though, so we need to
implement it differently (also checking the latest version of a repo
works differently).
---
 .../tools/parsing/tree-sitter/grammars.toml   |  73 ++++++++++
 .../tools/parsing/tree-sitter/update.nix      |   3 +-
 .../tools/parsing/tree-sitter/update_impl.py  | 129 +++++++++++-------
 3 files changed, 157 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.toml b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
index 343db97a0cc8..a89d4fde7a5e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars.toml
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
@@ -64,207 +64,280 @@ ignoredTreeSitterOrgRepos = [
 # Additional grammars that are not in the official github orga.
 # If you need a grammar that already exists in the official orga,
 # make sure to give it a different name.
+#
+# This can be type == "github", then it needs an orga and a repo.
+#
+# Or it can be type == "gitlab", then it needs a projectId,
+# which you can find under the repository name on gitlab.
 [otherGrammars.tree-sitter-beancount]
+type = "github"
 orga = "polarmutex"
 repo = "tree-sitter-beancount"
 [otherGrammars.tree-sitter-clojure]
+type = "github"
 orga = "sogaiu"
 repo = "tree-sitter-clojure"
 [otherGrammars.tree-sitter-comment]
+type = "github"
 orga = "stsewd"
 repo = "tree-sitter-comment"
 [otherGrammars.tree-sitter-dart]
+type = "github"
 orga = "usernobody14"
 repo = "tree-sitter-dart"
 [otherGrammars.tree-sitter-elisp]
+type = "github"
 orga = "wilfred"
 repo = "tree-sitter-elisp"
 [otherGrammars.tree-sitter-nix]
+type = "github"
 orga = "cstrahan"
 repo = "tree-sitter-nix"
 [otherGrammars.tree-sitter-latex]
+type = "github"
 orga = "latex-lsp"
 repo = "tree-sitter-latex"
 [otherGrammars.tree-sitter-lua]
+type = "github"
 orga = "MunifTanjim"
 repo = "tree-sitter-lua"
 [otherGrammars.tree-sitter-fennel]
+type = "github"
 orga = "travonted"
 repo = "tree-sitter-fennel"
 [otherGrammars.tree-sitter-make]
+type = "github"
 orga = "alemuller"
 repo = "tree-sitter-make"
 [otherGrammars.tree-sitter-markdown]
+type = "github"
 orga = "MDeiml"
 repo = "tree-sitter-markdown"
 [otherGrammars.tree-sitter-rego]
+type = "github"
 orga = "FallenAngel97"
 repo = "tree-sitter-rego"
 [otherGrammars.tree-sitter-rst]
+type = "github"
 orga = "stsewd"
 repo = "tree-sitter-rst"
 [otherGrammars.tree-sitter-svelte]
+type = "github"
 orga = "Himujjal"
 repo = "tree-sitter-svelte"
 [otherGrammars.tree-sitter-sql]
+type = "github"
 orga = "m-novikov"
 repo = "tree-sitter-sql"
 [otherGrammars.tree-sitter-vim]
+type = "github"
 orga = "vigoux"
 repo = "tree-sitter-viml"
 [otherGrammars.tree-sitter-yaml]
+type = "github"
 orga = "ikatyang"
 repo = "tree-sitter-yaml"
 [otherGrammars.tree-sitter-zig]
+type = "github"
 orga = "maxxnino"
 repo = "tree-sitter-zig"
 [otherGrammars.tree-sitter-fish]
+type = "github"
 orga = "ram02z"
 repo = "tree-sitter-fish"
 [otherGrammars.tree-sitter-dot]
+type = "github"
 orga = "rydesun"
 repo = "tree-sitter-dot"
 [otherGrammars.tree-sitter-norg]
+type = "github"
 orga = "nvim-neorg"
 repo = "tree-sitter-norg"
 [otherGrammars.tree-sitter-commonlisp]
+type = "github"
 orga = "thehamsta"
 repo = "tree-sitter-commonlisp"
 [otherGrammars.tree-sitter-cuda]
+type = "github"
 orga = "thehamsta"
 repo = "tree-sitter-cuda"
 [otherGrammars.tree-sitter-glsl]
+type = "github"
 orga = "thehamsta"
 repo = "tree-sitter-glsl"
 [otherGrammars.tree-sitter-dockerfile]
+type = "github"
 orga = "camdencheek"
 repo = "tree-sitter-dockerfile"
 [otherGrammars.tree-sitter-ledger]
+type = "github"
 orga = "cbarrete"
 repo = "tree-sitter-ledger"
 [otherGrammars.tree-sitter-gomod]
+type = "github"
 orga = "camdencheek"
 repo = "tree-sitter-go-mod"
 [otherGrammars.tree-sitter-gowork]
+type = "github"
 orga = "omertuc"
 repo = "tree-sitter-go-work"
 [otherGrammars.tree-sitter-graphql]
+type = "github"
 orga = "bkegley"
 repo = "tree-sitter-graphql"
 [otherGrammars.tree-sitter-pgn]
+type = "github"
 orga = "rolandwalker"
 repo = "tree-sitter-pgn"
 [otherGrammars.tree-sitter-perl]
+type = "github"
 orga = "ganezdragon"
 repo = "tree-sitter-perl"
 [otherGrammars.tree-sitter-kotlin]
+type = "github"
 orga = "fwcd"
 repo = "tree-sitter-kotlin"
 [otherGrammars.tree-sitter-scss]
+type = "github"
 orga = "serenadeai"
 repo = "tree-sitter-scss"
 [otherGrammars.tree-sitter-erlang]
+type = "github"
 orga = "abstractmachineslab"
 repo = "tree-sitter-erlang"
 [otherGrammars.tree-sitter-elixir]
+type = "github"
 orga = "elixir-lang"
 repo = "tree-sitter-elixir"
 [otherGrammars.tree-sitter-surface]
+type = "github"
 orga = "connorlay"
 repo = "tree-sitter-surface"
 [otherGrammars.tree-sitter-heex]
+type = "github"
 orga = "connorlay"
 repo = "tree-sitter-heex"
 [otherGrammars.tree-sitter-supercollider]
+type = "github"
 orga = "madskjeldgaard"
 repo = "tree-sitter-supercollider"
 [otherGrammars.tree-sitter-tlaplus]
+type = "github"
 orga = "tlaplus-community"
 repo = "tree-sitter-tlaplus"
 [otherGrammars.tree-sitter-glimmer]
+type = "github"
 orga = "alexlafroscia"
 repo = "tree-sitter-glimmer"
 [otherGrammars.tree-sitter-pug]
+type = "github"
 orga = "zealot128"
 repo = "tree-sitter-pug"
 [otherGrammars.tree-sitter-vue]
+type = "github"
 orga = "ikatyang"
 repo = "tree-sitter-vue"
 [otherGrammars.tree-sitter-elm]
+type = "github"
 orga = "elm-tooling"
 repo = "tree-sitter-elm"
 [otherGrammars.tree-sitter-yang]
+type = "github"
 orga = "hubro"
 repo = "tree-sitter-yang"
 [otherGrammars.tree-sitter-query]
+type = "github"
 orga = "nvim-treesitter"
 repo = "tree-sitter-query"
 [otherGrammars.tree-sitter-sparql]
+type = "github"
 orga = "bonabeavis"
 repo = "tree-sitter-sparql"
 [otherGrammars.tree-sitter-gdscript]
+type = "github"
 orga = "prestonknopp"
 repo = "tree-sitter-gdscript"
 [otherGrammars.tree-sitter-godot-resource]
+type = "github"
 orga = "prestonknopp"
 repo = "tree-sitter-godot-resource"
 [otherGrammars.tree-sitter-turtle]
+type = "github"
 orga = "bonabeavis"
 repo = "tree-sitter-turtle"
 [otherGrammars.tree-sitter-devicetree]
+type = "github"
 orga = "joelspadin"
 repo = "tree-sitter-devicetree"
 [otherGrammars.tree-sitter-r]
+type = "github"
 orga = "r-lib"
 repo = "tree-sitter-r"
 [otherGrammars.tree-sitter-bibtex]
+type = "github"
 orga = "latex-lsp"
 repo = "tree-sitter-bibtex"
 [otherGrammars.tree-sitter-fortran]
+type = "github"
 orga = "stadelmanma"
 repo = "tree-sitter-fortran"
 [otherGrammars.tree-sitter-cmake]
+type = "github"
 orga = "uyha"
 repo = "tree-sitter-cmake"
 [otherGrammars.tree-sitter-janet-simple]
+type = "github"
 orga = "sogaiu"
 repo = "tree-sitter-janet-simple"
 [otherGrammars.tree-sitter-json5]
+type = "github"
 orga = "joakker"
 repo = "tree-sitter-json5"
 [otherGrammars.tree-sitter-pioasm]
+type = "github"
 orga = "leo60228"
 repo = "tree-sitter-pioasm"
 [otherGrammars.tree-sitter-hjson]
+type = "github"
 orga = "winston0410"
 repo = "tree-sitter-hjson"
 [otherGrammars.tree-sitter-llvm]
+type = "github"
 orga = "benwilliamgraham"
 repo = "tree-sitter-llvm"
 [otherGrammars.tree-sitter-http]
+type = "github"
 orga = "ntbbloodbath"
 repo = "tree-sitter-http"
 [otherGrammars.tree-sitter-prisma]
+type = "github"
 orga = "victorhqc"
 repo = "tree-sitter-prisma"
 [otherGrammars.tree-sitter-org-nvim]
+type = "github"
 orga = "milisims"
 repo = "tree-sitter-org"
 [otherGrammars.tree-sitter-hcl]
+type = "github"
 orga = "MichaHoffmann"
 repo = "tree-sitter-hcl"
 [otherGrammars.tree-sitter-scheme]
+type = "github"
 orga = "6cdh"
 repo = "tree-sitter-scheme"
 [otherGrammars.tree-sitter-tiger]
+type = "github"
 orga = "ambroisie"
 repo = "tree-sitter-tiger"
 [otherGrammars.tree-sitter-nickel]
+type = "github"
 orga = "nickel-lang"
 repo = "tree-sitter-nickel"
 [otherGrammars.tree-sitter-smithy]
+type = "github"
 orga = "indoorvivants"
 repo = "tree-sitter-smithy"
 [otherGrammars.tree-sitter-jsonnet]
+type = "github"
 orga = "sourcegraph"
 repo = "tree-sitter-jsonnet"
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 4d1d12e6edb9..4f140c949733 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -14,6 +14,7 @@ let
   grammarsToml = builtins.fromTOML (builtins.readFile ./grammars.toml);
 
 
+  # a list of {nixRepoAttrName, type, <type-specific>}
   allGrammars =
     let
       # All grammars in the tree sitter orga we know of
@@ -23,6 +24,7 @@ let
             {
               name = repo;
               value = {
+                type = "github";
                 orga = "tree-sitter";
                 inherit repo;
               };
@@ -34,7 +36,6 @@ let
           grammarsToml.otherGrammars
           treeSitterOrgaGrammars;
     in
-      # a list of {nixRepoAttrName, orga, repo}
       lib.mapAttrsToList
         (nixRepoAttrName: attrs: attrs // {
           inherit nixRepoAttrName;
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index b4bd7b7bdf12..824c0b82f2f1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -3,7 +3,7 @@ import json
 import subprocess as sub
 import os
 import sys
-from typing import Iterator, Any, Literal
+from typing import Iterator, Any, Literal, NoReturn, TypedDict, cast
 from tempfile import NamedTemporaryFile
 
 debug: bool = True if os.environ.get("DEBUG", False) else False
@@ -21,6 +21,10 @@ def log(msg: str) -> None:
     print(msg, file=sys.stderr)
 
 
+def critical(msg: str) -> NoReturn:
+    sys.exit(f"ERROR: {msg}")
+
+
 def atomically_write(file_path: str, content: bytes) -> None:
     """atomically write the content into `file_path`"""
     with NamedTemporaryFile(
@@ -58,7 +62,7 @@ def curl_result(output: bytes) -> Any | Literal["not found"]:
         case dict(res):
             message: str = res.get("message", "")
             if "rate limit" in message:
-                sys.exit("Rate limited by the Github API")
+                critical("Rate limited by the Github API")
             if "Not Found" in message:
                 return "not found"
     # if the result is another type, we can pass it on
@@ -86,50 +90,81 @@ def run_cmd(args: Args) -> bytes:
 
 Dir = str
 
+GithubRepo = TypedDict(
+    "GithubRepo", {
+        "orga": str,
+        "repo": str
+    }
+)
+
+GitlabRepo = TypedDict(
+    "GitlabRepo", {
+        "projectId": str
+    }
+)
+
+FetchRepoArg = TypedDict(
+    "FetchRepoArg", {
+        "type": str,
+        "outputDir": Dir,
+        "nixRepoAttrName": str
+    }
+
+)
+
 
 def fetchRepo() -> None:
     """fetch the given repo and write its nix-prefetch output to the corresponding grammar json file"""
-    match jsonArg:
-        case {
-            "orga": orga,
-            "repo": repo,
-            "outputDir": outputDir,
-            "nixRepoAttrName": nixRepoAttrName,
-        }:
-            token: str | None = os.environ.get("GITHUB_TOKEN", None)
-            out = run_cmd(
-                curl_github_args(
-                    token,
-                    url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
-                )
-            )
-            release: str
-            match curl_result(out):
-                case "not found":
-                    # github sometimes returns an empty list even tough there are releases
-                    log(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD")
-                    release = "HEAD"
-                case {"tag_name": tag_name}:
-                    release = tag_name
-                case _:
-                    sys.exit(f"git result for {orga}/{repo} did not have a `tag_name` field")
-
-            log(f"Fetching latest release ({release}) of {orga}/{repo} …")
-            res = run_cmd(
-                nix_prefetch_git_args(
-                    url=f"https://github.com/{quote(orga)}/{quote(repo)}",
-                    version_rev=release
-                )
-            )
-            atomically_write(
-                file_path=os.path.join(
-                    outputDir,
-                    f"{nixRepoAttrName}.json"
-                ),
-                content=res
-            )
+    arg = cast(FetchRepoArg, jsonArg)
+    if debug:
+        log(f"Fetching repo {arg}")
+    match arg["type"]:
+        case "github":
+            repo = cast(GithubRepo, jsonArg)
+            res = fetchGithubRepo(repo)
+        case "gitlab":
+            # repo = cast(GitlabRepo, jsonArg)
+            critical("gitlab repos not yet implemented")
+        case other:
+            critical(f'''Do not yet know how to handle the repo type "{other}"''')
+    attrName = jsonArg["nixRepoAttrName"]
+    atomically_write(
+        file_path=os.path.join(
+            arg["outputDir"],
+            f"{attrName}.json"
+        ),
+        content=res
+    )
+
+
+def fetchGithubRepo(r: GithubRepo) -> bytes:
+    token: str | None = os.environ.get("GITHUB_TOKEN", None)
+    orga = r["orga"]
+    repo = r["repo"]
+    out = run_cmd(
+        curl_github_args(
+            token,
+            url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
+        )
+    )
+    release: str
+    match curl_result(out):
+        case "not found":
+            # github sometimes returns an empty list even tough there are releases
+            log(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD")
+            release = "HEAD"
+        case {"tag_name": tag_name}:
+            release = tag_name
         case _:
-            sys.exit("input json must have `orga` and `repo` keys")
+            critical(f"git result for {orga}/{repo} did not have a `tag_name` field")
+
+    log(f"Fetching latest release ({release}) of {orga}/{repo} …")
+    return run_cmd(
+        nix_prefetch_git_args(
+            url=f"https://github.com/{quote(orga)}/{quote(repo)}",
+            version_rev=release
+        )
+    )
 
 
 def fetchOrgaLatestRepos(orga: str) -> set[str]:
@@ -143,7 +178,7 @@ def fetchOrgaLatestRepos(orga: str) -> set[str]:
     )
     match curl_result(out):
         case "not found":
-            sys.exit(f"github organization {orga} not found")
+            critical(f"github organization {orga} not found")
         case list(repos):
             res: list[str] = []
             for repo in repos:
@@ -151,8 +186,8 @@ def fetchOrgaLatestRepos(orga: str) -> set[str]:
                 if name:
                     res.append(name)
             return set(res)
-        case _:
-            sys.exit("github result was not a list of repos, but {other}")
+        case other:
+            critical(f"github result was not a list of repos, but {other}")
 
 
 def checkTreeSitterRepos(latest_github_repos: set[str]) -> None:
@@ -163,7 +198,7 @@ def checkTreeSitterRepos(latest_github_repos: set[str]) -> None:
     unknown = latest_github_repos - (known | ignored)
 
     if unknown:
-        sys.exit(f"These repositories are neither known nor ignored:\n{unknown}")
+        critical(f"These repositories are neither known nor ignored:\n{unknown}")
 
 
 NixRepoAttrName = str
@@ -206,4 +241,4 @@ match mode:
     case "print-all-grammars-nix-file":
         printAllGrammarsNixFile()
     case _:
-        sys.exit(f"mode {mode} unknown")
+        critical(f"mode {mode} unknown")
