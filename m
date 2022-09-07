From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] tree-sitter/update: move pyhon impl into its own file
Date: Wed, 07 Sep 2022 01:21:29 +0000
Message-ID: <190083.patch.7cc677de338f@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/7cc677de338f392288eaae624a1ce3ef1f02c6c4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps with syntax highlighting & editor support
---
 .../tools/parsing/tree-sitter/update.nix      | 86 +------------------
 .../tools/parsing/tree-sitter/update_impl.py  | 83 ++++++++++++++++++
 2 files changed, 84 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/update_impl.py

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index d4b66f83beff..8181280df7ed 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -410,91 +410,7 @@ let
   # implementation of the fetching of repo information from github
   fetchImpl = writers.writePython3 "fetchImpl" {
     flakeIgnore = ["E501"];
-  } ''
-    from urllib.parse import quote
-    import json
-    import subprocess as sub
-    import os
-    import sys
-
-    debug = True if os.environ.get("DEBUG", False) else False
-
-    mode = sys.argv[1]
-    jsonArg = json.loads(sys.argv[2])
-
-
-    def curl_github_args(token, url):
-        """Query the github API via curl"""
-        yield "curl"
-        if not debug:
-            yield "--silent"
-        if token:
-            yield "-H"
-            yield f"Authorization: token {token}"
-        yield url
-
-
-    def curl_result(orga, repo, output):
-        """Parse the curl result of the github API"""
-        res = json.loads(output)
-        message = res.get("message", "")
-        if "rate limit" in message:
-            sys.exit("Rate limited by the Github API")
-        if "Not Found" in message:
-            # repository not there or no releases; if the repo is missing,
-            # we’ll notice when we try to clone it
-            return {}
-        return res
-
-
-    def nix_prefetch_args(url, version_rev):
-        """Prefetch a git repository"""
-        yield "nix-prefetch-git"
-        if not debug:
-            yield "--quiet"
-        yield "--no-deepClone"
-        yield "--url"
-        yield url
-        yield "--rev"
-        yield version_rev
-
-
-    def fetchRepo():
-        """fetch the given repo and print its nix-prefetch output to stdout"""
-        match jsonArg:
-            case {"orga": orga, "repo": repo}:
-                token = os.environ.get("GITHUB_TOKEN", None)
-                curl_cmd = list(curl_github_args(
-                    token,
-                    url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
-                ))
-                if debug:
-                    print(curl_cmd, file=sys.stderr)
-                out = sub.check_output(curl_cmd)
-                release = curl_result(orga, repo, out).get("tag_name", None)
-
-                # github sometimes returns an empty list even tough there are releases
-                if not release:
-                    print(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD", file=sys.stderr)
-                    release = "HEAD"
-
-                print(f"Fetching latest release ({release}) of {orga}/{repo} …", file=sys.stderr)
-                sub.check_call(
-                    list(nix_prefetch_args(
-                        url=f"https://github.com/{quote(orga)}/{quote(repo)}",
-                        version_rev=release
-                    ))
-                )
-            case _:
-                sys.exit("input json must have `orga` and `repo` keys")
-
-
-    match mode:
-        case "fetch-repo":
-            fetchRepo()
-        case _:
-            sys.exit(f"mode {mode} unknown")
-  '';
+  } ./update_impl.py;
 
   # find the latest repos of a github organization
   latestGithubRepos = { orga }: writeShellScript "latest-github-repos" ''
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
new file mode 100644
index 000000000000..63ace17c3583
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -0,0 +1,83 @@
+from urllib.parse import quote
+import json
+import subprocess as sub
+import os
+import sys
+
+debug = True if os.environ.get("DEBUG", False) else False
+
+mode = sys.argv[1]
+jsonArg = json.loads(sys.argv[2])
+
+
+def curl_github_args(token, url):
+    """Query the github API via curl"""
+    yield "curl"
+    if not debug:
+        yield "--silent"
+    if token:
+        yield "-H"
+        yield f"Authorization: token {token}"
+    yield url
+
+
+def curl_result(orga, repo, output):
+    """Parse the curl result of the github API"""
+    res = json.loads(output)
+    message = res.get("message", "")
+    if "rate limit" in message:
+        sys.exit("Rate limited by the Github API")
+    if "Not Found" in message:
+        # repository not there or no releases; if the repo is missing,
+        # we’ll notice when we try to clone it
+        return {}
+    return res
+
+
+def nix_prefetch_args(url, version_rev):
+    """Prefetch a git repository"""
+    yield "nix-prefetch-git"
+    if not debug:
+        yield "--quiet"
+    yield "--no-deepClone"
+    yield "--url"
+    yield url
+    yield "--rev"
+    yield version_rev
+
+
+def fetchRepo():
+    """fetch the given repo and print its nix-prefetch output to stdout"""
+    match jsonArg:
+        case {"orga": orga, "repo": repo}:
+            token = os.environ.get("GITHUB_TOKEN", None)
+            curl_cmd = list(curl_github_args(
+                token,
+                url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
+            ))
+            if debug:
+                print(curl_cmd, file=sys.stderr)
+            out = sub.check_output(curl_cmd)
+            release = curl_result(orga, repo, out).get("tag_name", None)
+
+            # github sometimes returns an empty list even tough there are releases
+            if not release:
+                print(f"uh-oh, latest for {orga}/{repo} is not there, using HEAD", file=sys.stderr)
+                release = "HEAD"
+
+            print(f"Fetching latest release ({release}) of {orga}/{repo} …", file=sys.stderr)
+            sub.check_call(
+                list(nix_prefetch_args(
+                    url=f"https://github.com/{quote(orga)}/{quote(repo)}",
+                    version_rev=release
+                ))
+            )
+        case _:
+            sys.exit("input json must have `orga` and `repo` keys")
+
+
+match mode:
+    case "fetch-repo":
+        fetchRepo()
+    case _:
+        sys.exit(f"mode {mode} unknown")
