From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/generators: fix error message
Date: Fri, 23 Jul 2021 09:23:03 +0000
Message-ID: <131205.patch.681758d41588@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205/commits/681758d41588c27aaa6f3c3a72184dcc4d0aeba8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 9271b9746aee..bd82f0a19af1 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -197,7 +197,7 @@ rec {
 
   withRecursion =
     args@{
-      /* If this option is not null, `toPretty` will stop evaluating at a certain depth */
+      /* If this option is not null, the given value will stop evaluating at a certain depth */
       depthLimit
       /* If this option is true, an error will be thrown, if a certain given depth is exceeded */
     , throwOnDepthLimit ? true
@@ -207,7 +207,7 @@ rec {
         transform = depth:
           if depthLimit != null && depth > depthLimit then
             if throwOnDepthLimit
-              then throw "Exceeded maximum eval-depth limit of ${toString depthLimit} while trying to pretty-print with `generators.withRecursion'!"
+              then throw "Exceeded maximum eval-depth limit of ${toString depthLimit} while trying to evaluate with `generators.withRecursion'!"
               else const "<unevaluated>"
           else id;
         mapAny = with builtins; depth: v:
