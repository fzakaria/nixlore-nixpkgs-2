From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] tree-sitter/update: implement gitlab support & add jsonc grammar
Date: Mon, 07 Nov 2022 14:16:09 +0000
Message-ID: <200028.patch.8de3f17520a1@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/8de3f17520a1abdb255e2ceb9ebb2b80c18efc9a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the gitlab API to download the jsonc grammar.

Currently the gitlab support only allows for gitlab.com, but that
could be changed quite easily.

I opted for copying a lot of the github code, since it’s too early to
factor out shared code.
---
 .../tools/parsing/tree-sitter/grammars.toml   |  3 +
 .../parsing/tree-sitter/grammars/default.nix  |  1 +
 .../grammars/tree-sitter-jsonc.json           | 11 +++
 .../tools/parsing/tree-sitter/update_impl.py  | 68 ++++++++++++++++---
 4 files changed, 75 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-jsonc.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.toml b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
index a89d4fde7a5e..9f9ecd308e3f 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars.toml
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
@@ -341,3 +341,6 @@ repo = "tree-sitter-smithy"
 type = "github"
 orga = "sourcegraph"
 repo = "tree-sitter-jsonnet"
+[otherGrammars.tree-sitter-jsonc]
+type = "gitlab"
+projectId = "24426815"
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 5b3862082d8f..7854e6972335 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -46,6 +46,7 @@
   tree-sitter-jsdoc = lib.importJSON ./tree-sitter-jsdoc.json;
   tree-sitter-json = lib.importJSON ./tree-sitter-json.json;
   tree-sitter-json5 = lib.importJSON ./tree-sitter-json5.json;
+  tree-sitter-jsonc = lib.importJSON ./tree-sitter-jsonc.json;
   tree-sitter-jsonnet = lib.importJSON ./tree-sitter-jsonnet.json;
   tree-sitter-julia = lib.importJSON ./tree-sitter-julia.json;
   tree-sitter-kotlin = lib.importJSON ./tree-sitter-kotlin.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-jsonc.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-jsonc.json
new file mode 100644
index 000000000000..f29175254b48
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-jsonc.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://gitlab.com/WhyNotHugo/tree-sitter-jsonc.git",
+  "rev": "02b01653c8a1c198ae7287d566efa86a135b30d5",
+  "date": "2021-03-07T20:32:20+01:00",
+  "path": "/nix/store/hqh4kxw3fp9hr3yglsxv9d2kvcvpzdfa-tree-sitter-jsonc",
+  "sha256": "0mc68i7shwmn88iv3lcqyjvrhy3b62h02k272is7chk2yiw3crw9",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index 824c0b82f2f1..f23c40175aee 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -55,7 +55,17 @@ def curl_github_args(token: str | None, url: str) -> Args:
     yield url
 
 
-def curl_result(output: bytes) -> Any | Literal["not found"]:
+def curl_gitlab_args(url: str) -> Args:
+    """Query the gitlab API via curl"""
+    yield bins["curl"]
+    if not debug:
+        yield "--silent"
+    # follow redirects
+    yield "--location"
+    yield url
+
+
+def github_curl_result(output: bytes) -> Any | Literal["not found"]:
     """Parse the curl result of the github API"""
     res: Any = json.loads(output)
     match res:
@@ -69,6 +79,12 @@ def curl_result(output: bytes) -> Any | Literal["not found"]:
     return res
 
 
+def gitlab_curl_result(output: bytes) -> Any:
+    """Parse the curl result of the gitlab API"""
+    res: Any = json.loads(output)
+    return res
+
+
 def nix_prefetch_git_args(url: str, version_rev: str) -> Args:
     """Prefetch a git repository"""
     yield bins["nix-prefetch-git"]
@@ -99,6 +115,7 @@ GithubRepo = TypedDict(
 
 GitlabRepo = TypedDict(
     "GitlabRepo", {
+        "nixRepoAttrName": str,
         "projectId": str
     }
 )
@@ -109,7 +126,6 @@ FetchRepoArg = TypedDict(
         "outputDir": Dir,
         "nixRepoAttrName": str
     }
-
 )
 
 
@@ -120,11 +136,9 @@ def fetchRepo() -> None:
         log(f"Fetching repo {arg}")
     match arg["type"]:
         case "github":
-            repo = cast(GithubRepo, jsonArg)
-            res = fetchGithubRepo(repo)
+            res = fetchGithubRepo(cast(GithubRepo, jsonArg))
         case "gitlab":
-            # repo = cast(GitlabRepo, jsonArg)
-            critical("gitlab repos not yet implemented")
+            res = fetchGitlabRepo(cast(GitlabRepo, jsonArg))
         case other:
             critical(f'''Do not yet know how to handle the repo type "{other}"''')
     attrName = jsonArg["nixRepoAttrName"]
@@ -148,7 +162,7 @@ def fetchGithubRepo(r: GithubRepo) -> bytes:
         )
     )
     release: str
-    match curl_result(out):
+    match github_curl_result(out):
         case "not found":
             # github sometimes returns an empty list even tough there are releases
             log(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD")
@@ -167,6 +181,44 @@ def fetchGithubRepo(r: GithubRepo) -> bytes:
     )
 
 
+def fetchGitlabRepo(r: GitlabRepo) -> bytes:
+    projectId = r["projectId"]
+    nixRepoAttrName = r["nixRepoAttrName"]
+    out = run_cmd(
+        curl_gitlab_args(
+            url=f"https://gitlab.com/api/v4/projects/{quote(projectId)}/repository/tags?order_by=version&sort=desc"
+        )
+    )
+    release: str
+    projectName = f'''"{nixRepoAttrName}" (Gitlab projectId: {projectId})'''
+    match gitlab_curl_result(out):
+        case list([]):
+            log(f"uh-oh, no release find for for {projectName}, using HEAD")
+            release = "HEAD"
+        case list([{"name": tag_name}, *_]):
+            release = tag_name
+        case _:
+            critical(f"tag list for {projectName} did not have a `name` field: {out.decode()}")
+    out = run_cmd(
+        curl_gitlab_args(
+            url=f"https://gitlab.com/api/v4/projects/{quote(projectId)}"
+        )
+    )
+    url: str
+    match gitlab_curl_result(out):
+        case {"http_url_to_repo": url}:
+            url = url
+        case _:
+            critical(f"repository result for {projectName} did not have a `http_url_to_repo` field: {out.decode()}")
+    log(f"Fetching latest release ({release}) of {projectName} …")
+    return run_cmd(
+        nix_prefetch_git_args(
+            url,
+            version_rev=release
+        )
+    )
+
+
 def fetchOrgaLatestRepos(orga: str) -> set[str]:
     """fetch the latest (100) repos from the given github organization"""
     token: str | None = os.environ.get("GITHUB_TOKEN", None)
@@ -176,7 +228,7 @@ def fetchOrgaLatestRepos(orga: str) -> set[str]:
             url=f"https://api.github.com/orgs/{quote(orga)}/repos?per_page=100"
         )
     )
-    match curl_result(out):
+    match github_curl_result(out):
         case "not found":
             critical(f"github organization {orga} not found")
         case list(repos):
