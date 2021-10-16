From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] qt6.qtModule: remove hasPlugin interface TODO rebase fixup a67bd4f
Date: Sat, 16 Oct 2021 14:45:11 +0000
Message-ID: <141883.patch.78ad2d0bfe2c@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/78ad2d0bfe2cf9ead9907394302f2142c7eb19a0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some packages have no $out -> simply set outputs
---
 pkgs/development/libraries/qt-6/qtModule.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index b36030eb31a3..c4a9a96dbc1a 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -4,11 +4,9 @@ let inherit (lib) licenses maintainers platforms; in
 
 { self, srcs, patches }:
 
-argsRaw:
+args:
 
 let
-  # TODO? disable setting args.outputs manually, allow only args.hasPlugins
-  args = { hasPlugins = false; } // argsRaw;
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
@@ -21,7 +19,7 @@ mkDerivation (args // {
   nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl cmake ];
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
-  outputs = args.outputs or [ "out" "dev" ] ++ lib.optional args.hasPlugins "bin";
+  outputs = args.outputs or [ "out" "dev" ];
   setOutputFlags = args.setOutputFlags or false;
 
   # FIXME only needed for qt6
@@ -125,8 +123,6 @@ mkDerivation (args // {
         find $out/plugins
         echo 'listing plugins done'
         echo 'todo: in qtModule for ${pname}-${version}, set:'
-        echo '  hasPlugins = true;'
-        echo 'or set:'
         echo '  outputs = [ "out" "dev" "bin" ];'
         exit 1
       fi
@@ -136,8 +132,6 @@ mkDerivation (args // {
     elif [ -n "$bin" ]; then
       echo 'fatal error: qt module has no plugins but "bin" output'
       echo 'todo: in qtModule for ${pname}-${version}, remove:'
-      echo '  hasPlugins = true;'
-      echo 'or remove:'
       echo '  outputs = [ "out" "dev" "bin" ];'
     fi
 
