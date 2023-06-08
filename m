From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pathspec: add key reverse dependencies to passthru.tests
Date: Thu, 08 Jun 2023 01:07:05 +0000
Message-ID: <236555.patch.af027d68a4d7@nixpkgs.nixlore.dev>
In-Reply-To: <236555@nixpkgs.nixlore.dev>
References: <236555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236555/commits/af027d68a4d72d50be515dd74b073ad74d0cf5ae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 904b372cb475833b149b78487cddadcbbb103578)
---
 pkgs/development/python-modules/pathspec/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
index 539da37ba0fd..b43bcdb2382b 100644
--- a/pkgs/development/python-modules/pathspec/default.nix
+++ b/pkgs/development/python-modules/pathspec/default.nix
@@ -4,6 +4,12 @@
 , pythonOlder
 , flit-core
 , unittestCheckHook
+
+# for passthru.tests
+, awsebcli
+, black
+, hatchling
+, yamllint
 }:
 
 buildPythonPackage rec {
@@ -28,6 +34,10 @@ buildPythonPackage rec {
     unittestCheckHook
   ];
 
+  passthru.tests = {
+    inherit awsebcli black hatchling yamllint;
+  };
+
   meta = {
     description = "Utility library for gitignore-style pattern matching of file paths";
     homepage = "https://github.com/cpburnz/python-path-specification";
