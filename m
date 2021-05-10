From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] build-mix: fix env vars
Date: Mon, 10 May 2021 03:50:52 +0000
Message-ID: <122415.patch.d70c0aa9e156@nixpkgs.nixlore.dev>
In-Reply-To: <122415@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415/commits/d70c0aa9e15653131f89ee23b4baba996067dd89
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index fb6f1d6dc88f..22251730ac96 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -13,6 +13,7 @@
 , configurePhase ? null
 , meta ? { }
 , enableDebugInfo ? false
+, mixEnv ? "prod"
 , ...
 }@attrs:
 
@@ -20,8 +21,6 @@ with lib;
 
 let
 
-  debugInfoFlag = lib.optionalString (enableDebugInfo || elixir.debugInfo) "--debug-info";
-
   shell = drv: stdenv.mkDerivation {
     name = "interactive-shell-${drv.name}";
     buildInputs = [ drv ];
@@ -37,6 +36,10 @@ let
 
     inherit src;
 
+    MIXENV = mixEnv;
+    MIX_DEBUG = if enableDebugInfo then 1 else 0;
+    HEX_OFFLINE = 1;
+
     setupHook =
       if setupHook == null
       then
@@ -62,9 +65,9 @@ let
       if buildPhase == null
       then ''
         runHook preBuild
-        export HEX_OFFLINE=1
-        export HEX_HOME=`pwd`
-        mix compile ${debugInfoFlag} --no-deps-check
+        export HEX_HOME="$TEMPDIR/hex"
+        export MIX_HOME="$TEMPDIR/mix"
+        mix compile --no-deps-check
         runHook postBuild
       ''
       else buildPhase;
@@ -73,7 +76,6 @@ let
       if installPhase == null
       then ''
         runHook preInstall
-        MIXENV=prod
         if [ -d "_build/shared" ]; then
           MIXENV=shared
         fi
