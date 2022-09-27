From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] lib/generators.nix: remove unused bindings
Date: Tue, 27 Sep 2022 02:23:49 +0000
Message-ID: <193132.patch.07b3a5a0ddb5@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/07b3a5a0ddb569cf903101db3650c0a645b1426d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 431b93c4ebbc..40e88b563490 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -243,7 +243,7 @@ rec {
   toYAML = {}@args: toJSON args;
 
   withRecursion =
-    args@{
+    {
       /* If this option is not null, the given value will stop evaluating at a certain depth */
       depthLimit
       /* If this option is true, an error will be thrown, if a certain given depth is exceeded */
@@ -287,7 +287,7 @@ rec {
     allowPrettyValues ? false,
     /* If this option is true, the output is indented with newlines for attribute sets and lists */
     multiline ? true
-  }@args:
+  }:
     let
     go = indent: v: with builtins;
     let     isPath   = v: typeOf v == "path";
