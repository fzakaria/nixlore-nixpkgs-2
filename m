From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.sphinxHook: Rename loop var in source root detection
Date: Tue, 23 Aug 2022 13:50:37 +0000
Message-ID: <188032.patch.caf2d010edbe@nixpkgs.nixlore.dev>
In-Reply-To: <188032@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032/commits/caf2d010edbe5cd2193b9849798fa44858e08c00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loop variable to find the documentation source root was
unnecessarily short, rename it to something meaningful.
---
 .../interpreters/python/hooks/sphinx-hook.sh           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index ab5e0f83a337..e38562d85546 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -6,7 +6,7 @@ declare -a __sphinxBuilders
 buildSphinxPhase() {
     echo "Executing buildSphinxPhase"
 
-    local __sphinxRoot="" o
+    local __sphinxRoot=""
     runHook preBuildSphinx
 
     if [[ -n "${sphinxRoot:-}" ]] ; then  # explicit root
@@ -16,10 +16,10 @@ buildSphinxPhase() {
         fi
         __sphinxRoot=$sphinxRoot
     else
-        for o in doc docs doc/source docs/source ; do
-            if [[ -f "$o/conf.py" ]] ; then
-                echo "Sphinx documentation found in $o"
-                __sphinxRoot=$o
+        for candidate in doc docs doc/source docs/source ; do
+            if [[ -f "$candidate/conf.py" ]] ; then
+                echo "Sphinx documentation found in $candidate"
+                __sphinxRoot=$candidate
                 break
             fi
         done
