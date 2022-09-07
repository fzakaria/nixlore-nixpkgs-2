From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] tree-sitter/update: get executables from nix instead of environment
Date: Wed, 07 Sep 2022 01:21:30 +0000
Message-ID: <190083.patch.bbb27da68ac4@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/bbb27da68ac444fd1eaf810293a78bf30808294d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a small bug, the update script should of course not depend on
any executables in the environment.

Since we don’t use a nix string anymore, interpolation is out of the
question, so we pass it as arglib environment json string.
---
 .../development/tools/parsing/tree-sitter/update.nix | 12 +++++++++---
 .../tools/parsing/tree-sitter/update_impl.py         |  5 +++--
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 8181280df7ed..9655dd0f0ef7 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -408,9 +408,15 @@ let
   urlEscape = x: x;
 
   # implementation of the fetching of repo information from github
-  fetchImpl = writers.writePython3 "fetchImpl" {
-    flakeIgnore = ["E501"];
-  } ./update_impl.py;
+  fetchImpl = writeShellScript "fetchImpl-wrapped" ''
+    env ARGLIB_JSON=${lib.escapeShellArg (lib.generators.toJSON {} {
+      curl = "${curl}/bin/curl";
+      nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
+    })} \
+      ${writers.writePython3 "fetchImpl" {
+          flakeIgnore = ["E501"];
+        } ./update_impl.py} "$@"
+  '';
 
   # find the latest repos of a github organization
   latestGithubRepos = { orga }: writeShellScript "latest-github-repos" ''
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index 63ace17c3583..37378feea6be 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -5,6 +5,7 @@ import os
 import sys
 
 debug = True if os.environ.get("DEBUG", False) else False
+bins = json.loads(os.environ['ARGLIB_JSON'])
 
 mode = sys.argv[1]
 jsonArg = json.loads(sys.argv[2])
@@ -12,7 +13,7 @@ jsonArg = json.loads(sys.argv[2])
 
 def curl_github_args(token, url):
     """Query the github API via curl"""
-    yield "curl"
+    yield bins["curl"]
     if not debug:
         yield "--silent"
     if token:
@@ -36,7 +37,7 @@ def curl_result(orga, repo, output):
 
 def nix_prefetch_args(url, version_rev):
     """Prefetch a git repository"""
-    yield "nix-prefetch-git"
+    yield bins["nix-prefetch-git"]
     if not debug:
         yield "--quiet"
     yield "--no-deepClone"
