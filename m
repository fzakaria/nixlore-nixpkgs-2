From: "Leon Schoorl" <leon@qbaylogic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime: fix wrappers: avoid splitting args with spaces
Date: Wed, 24 Aug 2022 12:46:48 +0000
Message-ID: <188168.patch.e22fc5e403bb@nixpkgs.nixlore.dev>
In-Reply-To: <188168@nixpkgs.nixlore.dev>
References: <188168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188168/commits/e22fc5e403bb3759c84c052118641200db5df282
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated wrappers where splitting arguments containing spaces.

Because they were using $@ without surrounding quotes.
see also: https://www.shellcheck.net/wiki/SC2068
---
 pkgs/applications/editors/quartus-prime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 5a790e78090d..0de6a256a7e1 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -71,7 +71,7 @@ in buildFHSUserEnv rec {
     EXECUTABLES="${lib.concatStringsSep " " (quartusExecutables ++ qsysExecutables ++ modelsimExecutables)}"
     for executable in $EXECUTABLES; do
         echo "#!${stdenv.shell}" >> $out/$executable
-        echo "$WRAPPER ${unwrapped}/$executable \$@" >> $out/$executable
+        echo "$WRAPPER ${unwrapped}/$executable \"\$@\"" >> $out/$executable
     done
 
     cd $out
@@ -81,6 +81,6 @@ in buildFHSUserEnv rec {
   '';
 
   runScript = writeScript "${name}-wrapper" ''
-    exec $@
+    exec "$@"
   '';
 }
