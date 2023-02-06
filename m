From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghidra.withPatches: init
Date: Mon, 06 Feb 2023 17:39:25 +0000
Message-ID: <214970.patch.607cc2d4e78f@nixpkgs.nixlore.dev>
In-Reply-To: <214970@nixpkgs.nixlore.dev>
References: <214970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214970/commits/607cc2d4e78f286b5bd18027c1a64c140dd745e0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix   | 124 ++++++++++++++++++++++++-
 pkgs/tools/security/ghidra/default.nix |  16 +++-
 2 files changed, 138 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 2857019612d5..971f29320b6d 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -14,6 +14,8 @@
 , xcbuild
 , protobuf3_17
 , libredirect
+, symlinkJoin
+, callPackage
 }:
 
 let
@@ -107,7 +109,11 @@ HERE
     outputHash = "sha256-Z4RS3IzDP8V3SrrwOuX/hTlX7fs3woIhR8GPK/tFAzs=";
   };
 
-in stdenv.mkDerivation rec {
+in
+
+let ghidra =
+
+stdenv.mkDerivation rec {
   inherit pname version src;
 
   nativeBuildInputs = [
@@ -159,6 +165,120 @@ in stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
   '';
 
+  passthru = rec {
+    # TODO better? https://github.com/NixOS/nixpkgs/issues/59344
+    # WONTFIX: symlinkJoin does not replace existing files
+    # https://discourse.nixos.org/t/overriding-a-package-without-rebuilding-it/13898
+    /*
+    withPatches = patches: if patches == [] then ghidra else symlinkJoin {
+      name = ghidra.name + "-with-patches";
+      paths = [ ghidra ] ++ patches;
+    };
+    */
+    # example use:
+    # nix-build -E 'with import ./. {}; ghidra.withPatches (p: with p; [ scale-by-2 ])'
+    withPatches = getPatches: let selectedPatches = getPatches patches; in if selectedPatches == [] then ghidra else stdenv.mkDerivation {
+      # this works similar to patches in stdenv.mkDerivation
+      name = ghidra.name + "-with-patches";
+      #paths = [ ghidra ] ++ patches;
+      # TODO? use eval for patchPhase etc
+      buildCommand = ''
+        replaceSymlinkWithFile() {
+          if [ -L "$1" ]; then
+            cp --remove-destination "$(readlink "$1")" "$1"
+          fi
+        }
+
+        echo "adding base files"
+        # this breaks relative symlinks
+        #cp -r -s --no-preserve=mode ${ghidra} $out
+
+        # TODO? make this faster https://github.com/NixOS/nixpkgs/pull/214710
+        t1=$(date +%s.%N)
+        pushd ${ghidra} >/dev/null
+        if false; then
+        # adding base files done after 62.4797 seconds
+        while read file; do
+          d="$(dirname "$file")"
+          if ! [ -d "$out/$d" ]; then mkdir -p "$out/$d"; fi
+          if [ -L "$file" ]; then
+            cp -P --no-preserve=mode "$file" "$out/$d/"
+          else
+            cp -s --no-preserve=mode "${ghidra}/$file" "$out/$d/"
+          fi
+        done < <(find . -not -type d -printf "%P\n")
+        else
+        # adding base files done after 57.7547 seconds
+        while read file_type; do
+          file=''${file_type:0: -1}
+          type=''${file_type: -1}
+          case $type in
+            d)
+              mkdir -p "$out/$file"
+              ;;
+            l)
+              cp -P --no-preserve=mode "$file" "$out/$file"
+              ;;
+            *)
+              d="$(dirname "$file")"
+              cp -s --no-preserve=mode "${ghidra}/$file" "$out/$d/"
+          esac
+        done < <(find . -printf "%P%y\n")
+        fi
+        popd >/dev/null
+        t2=$(date +%s.%N)
+        dt=$(echo $t1 $t2 | awk '{print $2 - $1}')
+        echo adding base files done after $dt seconds
+
+        echo "fixing wrappers"
+        replaceSymlinkWithFile $out/lib/ghidra/ghidraRun
+        for wrapper in lib/ghidra/support/launch.sh; do
+          echo fixing wrapper: $out/$wrapper
+          replaceSymlinkWithFile $out/$wrapper
+          substituteInPlace $out/$wrapper \
+            --replace ${ghidra} $out
+        done
+
+        echo "applying patches"
+        ${lib.concatStringsSep "\n" (map (patch: ''
+          echo "applying patch: ${if builtins.isAttrs patch then patch.name else patch.outPath}"
+          set -x # trace
+          # subshell
+          #( # FIXME subshell does not catch errors. "set -e" does not help
+            set -e
+            ${patch.patchPhase or ''
+              ${if (patch.prePatch or "") == "" then "" else ''
+              echo "running prePatch hook"
+              ${patch.prePatch}
+              ''}
+              ${if builtins.isAttrs patch then "" else ''
+              echo "adding patch files"
+              while read file; do
+                if [ -e "$out/$file" ]; then
+                  echo "replacing file: $file"
+                  rm "$out/$file"
+                else
+                  echo "adding file: $file"
+                  d="$(dirname "$file")"
+                  if ! [ -d "$out/$d" ]; then mkdir -p "$out/$d"; fi
+                fi
+                cp -s --no-preserve=mode --preserve=links "${patch}/$file" "$out/$file"
+              done < <(cd ${patch}; find . -not -type d -printf "%P\n")
+              ''}
+              ${if (patch.postPatch or "") == "" then "" else ''
+              echo "running postPatch hook"
+              ${patch.postPatch}
+              ''}
+            ''}
+          #) # subshell
+          set +x # trace off
+        '') selectedPatches)}
+      '';
+    };
+    patches = {
+    };
+  };
+
   meta = with lib; {
     description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
     homepage = "https://ghidra-sre.org/";
@@ -172,3 +292,5 @@ in stdenv.mkDerivation rec {
   };
 
 }
+
+; in ghidra
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 82809d03f305..12e6081ae823 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -22,7 +22,11 @@ let
     categories = [ "Development" ];
   };
 
-in stdenv.mkDerivation rec {
+in
+
+let ghidra =
+
+stdenv.mkDerivation rec {
   pname = "ghidra";
   version = "10.2.2";
   versiondate = "20221115";
@@ -68,6 +72,14 @@ in stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
   '';
 
+  passthru = {
+    # TODO better? mkOverridable?
+    withPatches = patches: symlinkJoin {
+      name = ghidra.name + "-with-patches";
+      paths = [ ghidra ] ++ patches;
+    };
+  };
+
   meta = with lib; {
     description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
     homepage = "https://github.com/NationalSecurityAgency/ghidra";
@@ -78,3 +90,5 @@ in stdenv.mkDerivation rec {
   };
 
 }
+
+; in ghidra
