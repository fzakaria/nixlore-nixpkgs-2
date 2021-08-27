From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] haxe: fix static build in ofborg-friendly way
Date: Fri, 27 Aug 2021 10:42:54 +0000
Message-ID: <135894.patch.a16b87413311@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/a16b87413311ae518bbf4a20fb4ffb4d8c087188
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/haxe/setup-hook.sh | 2 +-
 pkgs/top-level/stage.nix                      | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/haxe/setup-hook.sh b/pkgs/development/compilers/haxe/setup-hook.sh
index e6496107a5ee..8451b640f0a3 100644
--- a/pkgs/development/compilers/haxe/setup-hook.sh
+++ b/pkgs/development/compilers/haxe/setup-hook.sh
@@ -4,4 +4,4 @@ addHaxeLibPath() {
   fi
 }
 
-addEnvHooks "$targetOffset" addHaxeLibPath
+addEnvHooks "$hostOffset" addHaxeLibPath
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 49fae0fd17e2..b01ef584d206 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -237,8 +237,7 @@ let
       })] ++ overlays;
       crossOverlays = [ (import ./static.nix) ];
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      ${if stdenv.hostPlatform == stdenv.buildPlatform
-        then "localSystem" else "crossSystem"} = {
+      crossSystem = {
         isStatic = true;
         parsed = stdenv.hostPlatform.parsed // {
           abi = {
