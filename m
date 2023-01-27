From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Revert "lib/meta.nix: platformMatch: allow predicate functions"
Date: Fri, 27 Jan 2023 10:36:35 +0000
Message-ID: <212939.patch.778419b9e6e9@nixpkgs.nixlore.dev>
In-Reply-To: <212939@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939/commits/778419b9e6e9d82d5801b382070a81169f5920ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b7d097438b9b0f782a707f3295d320d824810864.
---
 lib/meta.nix                       | 7 +------
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index cdd3e1d596c0..62894aeb316b 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -78,15 +78,10 @@ rec {
 
        2. (modern) a pattern for the platform `parsed` field.
 
-       3. (functional) a predicate function returning a boolean.
-
      We can inject these into a pattern for the whole of a structured platform,
      and then match that.
   */
-  platformMatch = platform: elem:
-    if builtins.isFunction elem
-    then elem platform
-    else let
+  platformMatch = platform: elem: let
       pattern =
         if builtins.isString elem
         then { system = elem; }
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 94998bbfa0fe..751e19d1681a 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -271,7 +271,7 @@ let
     sourceProvenance = listOf lib.types.attrs;
     maintainers = listOf (attrsOf anything); # TODO use the maintainer type from lib/tests/maintainer-module.nix
     priority = int;
-    platforms = listOf (oneOf [ str (attrsOf anything) (functionTo bool) ]);   # see lib.meta.platformMatch
+    platforms = listOf (either str (attrsOf anything));   # see lib.meta.platformMatch
     hydraPlatforms = listOf str;
     broken = bool;
     unfree = bool;
