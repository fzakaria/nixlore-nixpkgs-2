From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Dwarf Therapist build on OS X
Date: Mon, 04 Jan 2021 06:34:13 +0000
Message-ID: <108371.patch.85aa58915d01@nixpkgs.nixlore.dev>
In-Reply-To: <108371@nixpkgs.nixlore.dev>
References: <108371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108371/commits/85aa58915d0135bc26ee561ed9ff3991e02e8022
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dwarf-therapist/default.nix               | 20 +++++++++++++--
 .../dwarf-therapist/dwarf-therapist.in        |  6 ++++-
 .../dwarf-therapist/wrapper.nix               | 25 +++++++++++++------
 3 files changed, 40 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
index f5c093e1f16c..f6051e207250 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
@@ -16,8 +16,24 @@ stdenv.mkDerivation rec {
   buildInputs = [ qtbase qtdeclarative ];
 
   installPhase = if stdenv.isDarwin then ''
-    mkdir -p $out/Applications
-    cp -r DwarfTherapist.app $out/Applications
+    local applications="$out/Applications"
+    mkdir -p "$applications"
+
+    local dt_app="$applications/DwarfTherapist.app"
+    cp -r DwarfTherapist.app "$dt_app"
+
+    local app_dir="$dt_app/Contents"
+    local res_dir="$app_dir/Resources"
+
+    local memory_layouts="$res_dir/memory_layouts"
+    mkdir -p "$memory_layouts"
+    cp -r ../share/memory_layouts/osx "$memory_layouts/"
+
+    # Linux compatibility
+    mkdir -p "$out/bin"
+    ln -s "$app_dir/MacOS/DwarfTherapist" "$out/bin/dwarftherapist"
+    mkdir -p "$out/share"
+    ln -s "$res_dir" "$out/share/dwarftherapist"
   '' else null;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in b/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
index 77936c430e2b..8193d33c73aa 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
@@ -19,7 +19,11 @@ update_path() {
   fi
 }
 
-cd "$install_dir/share/dwarftherapist"
+share_dir="$install_dir/share/dwarftherapist"
+if [ -d "$share_dir" ]; then
+  cd "$share_dir"
+fi
+
 update_path memory_layouts
 
 QT_QPA_PLATFORM_PLUGIN_PATH="@qt_plugin_path@" \
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
index 6871a611784c..2351628d7736 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
@@ -1,12 +1,15 @@
 { pkgs, stdenv, dwarf-therapist, dwarf-fortress, makeWrapper }:
 
 let
+  platform = if stdenv.isLinux then "linux" else
+               if stdenv.isDarwin then "osx" else
+               throw "Invalid platform: must be Linux or Darwin";
+
   platformSlug = if stdenv.targetPlatform.is32bit then
-    "linux32" else "linux64";
-  inifile = "linux/v0.${dwarf-fortress.baseVersion}.${dwarf-fortress.patchVersion}_${platformSlug}.ini";
+    "${platform}32" else "${platform}64";
 
+  inifile = "${platform}/v0.${dwarf-fortress.baseVersion}.${dwarf-fortress.patchVersion}_${platformSlug}.ini";
 in
-  
 stdenv.mkDerivation {
   name = "dwarf-therapist-${dwarf-therapist.version}";
   
@@ -20,7 +23,7 @@ stdenv.mkDerivation {
 
   buildCommand = ''
     mkdir -p $out/bin
-    ln -s $out/bin/dwarftherapist $out/bin/DwarfTherapist
+
     substitute $wrapper $out/bin/dwarftherapist \
       --subst-var-by stdenv_shell ${stdenv.shell} \
       --subst-var-by install $out \
@@ -29,14 +32,20 @@ stdenv.mkDerivation {
 
     chmod 755 $out/bin/dwarftherapist
 
+    if [ ! -f $out/bin/DwarfTherapist ]; then
+      # Case-sensitive filesystem; make a link
+      ln -s $out/bin/dwarftherapist $out/bin/DwarfTherapist
+    fi
+
     # Fix up memory layouts
-    rm -rf $out/share/dwarftherapist/memory_layouts/linux
-    mkdir -p $out/share/dwarftherapist/memory_layouts/linux
-    orig_md5=$(cat "${dwarf-fortress}/hash.md5.orig" | cut -c1-8)
-    patched_md5=$(cat "${dwarf-fortress}/hash.md5" | cut -c1-8)
     input_file="${dwarf-therapist}/share/dwarftherapist/memory_layouts/${inifile}"
     output_file="$out/share/dwarftherapist/memory_layouts/${inifile}"
 
+    rm -rf $out/share/dwarftherapist/memory_layouts/${platform}
+    mkdir -p $out/share/dwarftherapist/memory_layouts/${platform}
+    orig_md5=$(cat "${dwarf-fortress}/hash.md5.orig" | cut -c1-8)
+    patched_md5=$(cat "${dwarf-fortress}/hash.md5" | cut -c1-8)
+
     echo "[Dwarf Therapist Wrapper] Fixing Dwarf Fortress MD5 prefix:"
     echo "  Input:   $input_file"
     echo "  Search:  $orig_md5"
