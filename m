From: "the-furry-hubofeverything" <53921912+the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] blender: implement multi version packages
Date: Thu, 28 Sep 2023 06:57:05 +0000
Message-ID: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780/commits/2f21b6da4d434308063df9145eafe234092a5bbf
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved derivation to generic.nix, passthrough `pythonPackages`

roughly referenced pkgs/minecraft-servers/default.nix

blender_3_3: init 3.3.14
blender_3_6: init 3.6.7
blender_4_0: init 4.0.2
---
 pkgs/applications/misc/blender/default.nix   |  47 +++++++
 pkgs/applications/misc/blender/generic.nix   |  80 +++++++-----
 pkgs/applications/misc/blender/update.py     | 128 +++++++++++++++++++
 pkgs/applications/misc/blender/versions.json |  26 ++++
 pkgs/top-level/all-packages.nix              |  14 +-
 5 files changed, 259 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/applications/misc/blender/default.nix
 create mode 100755 pkgs/applications/misc/blender/update.py
 create mode 100644 pkgs/applications/misc/blender/versions.json

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
new file mode 100644
index 000000000000..3a9093d2634a
--- /dev/null
+++ b/pkgs/applications/misc/blender/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, llvmPackages_10
+, darwin
+, callPackage
+, python310Packages
+}:
+
+let
+  versions = lib.importJSON ./versions.json;
+
+  latestStable = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  latestLTS = lib.last (builtins.sort lib.versionOlder (builtins.attrNames (lib.filterAttrs (_: v: v.isLTS == true) versions)));
+
+  packages =
+    lib.mapAttrs'
+    (version: content: {
+      name = "blender_${version}";
+      value = callPackage ./generic.nix {
+        inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
+
+        # LLVM 11 crashes when compiling GHOST_SystemCocoa.mm
+        stdenv = if stdenv.isDarwin then llvmPackages_10.stdenv else stdenv;
+
+        # TODO Consider following https://vfxplatform.com/ for dependency tracking
+        # Like "VFX_RefCY": "2024", which outlines python 3.11, qt 6.5+ etc
+        pythonPackages = python310Packages;
+
+        inherit (content) version hashes isLTS;
+      };
+    })
+    versions;
+
+  packages-hip =
+    lib.mapAttrs'
+    (packageName: package: {
+      name = builtins.replaceStrings ["blender_"] [""] "blender-hip_${packageName}";
+      value = package.override {hipSupport = true;};
+    })
+    packages;
+in
+  packages
+  // packages-hip
+  // {
+    stable = packages."blender_${latestStable}";
+    lts = packages."blender_${latestLTS}";
+  }
diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
index 15409571a56c..e7f46852a9ca 100644
--- a/pkgs/applications/misc/blender/generic.nix
+++ b/pkgs/applications/misc/blender/generic.nix
@@ -1,11 +1,11 @@
 { config, stdenv, lib, fetchFromGitea, fetchzip, boost, cmake, ffmpeg, gettext, glew
 , ilmbase, libepoxy, libXi, libX11, libXext, libXrender
 , libjpeg, libpng, libsamplerate, libsndfile
-, libtiff, libwebp, libGLU, libGL, openal, opencolorio, openexr, openimagedenoise, openimageio, openjpeg, python310Packages
+, libtiff, libwebp, libGLU, libGL, openal, opencolorio, openexr, openimagedenoise, openimageio, openjpeg
 , openvdb, libXxf86vm, tbb, alembic
 , zlib, zstd, fftw, fftwFloat, opensubdiv, freetype, jemalloc, ocl-icd, addOpenGLRunpath
 , jackaudioSupport ? false, libjack2
-, cudaSupport ? config.cudaSupport, cudaPackages ? { }
+, cudaSupport ? config.cudaSupport, cudaPackages
 , hipSupport ? false, rocmPackages # comes with a significantly larger closure size
 , colladaSupport ? true, opencollada
 , spaceNavSupport ? stdenv.isLinux, libspnav
@@ -19,17 +19,18 @@
 , mesa
 , runCommand
 , callPackage
+, version, hashes, isLTS, pythonPackages, xvfb-run
 }:
 
 let
-  pythonPackages = python310Packages;
   inherit (pythonPackages) python;
-  blenderVersion = "4.0.2";
   buildEnv = callPackage ./wrapper.nix {};
   optix = fetchzip {
     # url taken from the archlinux blender PKGBUILD
+    # Using OptiX SDK 7.3 according to build instructions
+    # https://wiki.blender.org/wiki/Building_Blender/GPU_Binaries
     url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
-    sha256 = "0max1j4822mchj0xpz9lqzh91zkmvsn4py0r174cvqfz8z8ykjk8";
+    hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
   };
   libdecor' = libdecor.overrideAttrs (old: {
     # Blender uses private APIs, need to patch to expose them
@@ -39,36 +40,44 @@ let
     domain = "projects.blender.org";
     owner = "blender";
     repo = "blender-addons";
-    rev = "v${blenderVersion}";
-    hash = "sha256-tJhI4d8drU0uRb4HLarRuihQ9FNs35e+ewclcuqB8jo=";
+    rev = "v${version}";
+    hash = hashes.addons;
 
-    postFetch = "patch -p3 -d $out < ${./draco-p2.patch}";
+    postFetch = ''
+      patch -p3 -d $out < ${./draco-p2.patch}
+    '';
   };
 
 in
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "${blenderVersion}";
+  inherit version;
 
   src = fetchFromGitea {
     domain = "projects.blender.org";
     owner = "blender";
     repo = "blender";
-    rev = "v${blenderVersion}";
-    hash = "sha256-DLSiXfi+4F3a+mb96T9SWvM0dld5DQvQpHhFgePuwuQ=";
+    rev = "v${version}";
+    hash = hashes.blender;
+
+    # Blender 3.3 uses submodules, but 3.5+ doesnt.
+    # See https://projects.blender.org/blender/blender/pulls/104755
+    fetchSubmodules = lib.versionOlder version "3.5";
   };
 
-  prePatch = ''
+  prePatch = if lib.versionAtLeast version "3.5" then ''
     mkdir scripts/addons
     cp -Rv ${blender-addons}/* scripts/addons
-  '';
+  '' else ''
+    cp -Rv ${blender-addons}/* release/scripts/addons
+'';
 
   patches = [
     ./draco-p1.patch
   ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
 
   nativeBuildInputs =
-    [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev
+    [ cmake makeWrapper pythonPackages.wrapPython llvmPackages.llvm.dev
     ]
     ++ lib.optionals cudaSupport [
       addOpenGLRunpath
@@ -90,8 +99,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       openpgl
     ]
     ++ lib.optionals waylandSupport [
-      wayland wayland-protocols libffi libdecor' libxkbcommon dbus
-    ]
+      wayland wayland-protocols libffi libxkbcommon dbus
+    ] ++ (if lib.versionAtLeast version "4.0" then [libdecor'] else [libdecor])
     ++ lib.optionals (!stdenv.isAarch64) [
       openimagedenoise
       embree
@@ -111,11 +120,9 @@ stdenv.mkDerivation (finalAttrs: rec {
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
     ++ lib.optional colladaSupport opencollada
     ++ lib.optional spaceNavSupport libspnav;
-  pythonPath = with python310Packages; [ numpy requests zstandard ];
+  pythonPath = with pythonPackages; [ numpy requests zstandard ];
 
-  postPatch = ''
-  '' +
-    (if stdenv.isDarwin then ''
+  postPatch = (if stdenv.isDarwin then ''
       : > build_files/cmake/platform/platform_apple_xcode.cmake
       substituteInPlace source/creator/CMakeLists.txt \
         --replace '${"$"}{LIBDIR}/python' \
@@ -126,13 +133,14 @@ stdenv.mkDerivation (finalAttrs: rec {
         --replace '${"$"}{LIBDIR}/opencollada' \
                   '${opencollada}' \
         --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
-                  '${python310Packages.numpy}/${python.sitePackages}/numpy'
+                  '${pythonPackages.numpy}/${python.sitePackages}/numpy'
     '' else ''
       substituteInPlace extern/clew/src/clew.c --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
     '') +
     (lib.optionalString hipSupport ''
-      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
-      substituteInPlace extern/hipew/src/hipew.c --replace '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
+      substituteInPlace extern/hipew/src/hipew.c \
+        --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"' \
+        --replace '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
     '');
 
   cmakeFlags =
@@ -155,8 +163,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       "-DPYTHON_VERSION=${python.pythonVersion}"
       "-DWITH_PYTHON_INSTALL=OFF"
       "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
-      "-DPYTHON_NUMPY_PATH=${python310Packages.numpy}/${python.sitePackages}"
-      "-DPYTHON_NUMPY_INCLUDE_DIRS=${python310Packages.numpy}/${python.sitePackages}/numpy/core/include"
+      "-DPYTHON_NUMPY_PATH=${pythonPackages.numpy}/${python.sitePackages}"
+      "-DPYTHON_NUMPY_INCLUDE_DIRS=${pythonPackages.numpy}/${python.sitePackages}/numpy/core/include"
       "-DWITH_PYTHON_INSTALL_REQUESTS=OFF"
       "-DWITH_OPENVDB=ON"
       "-DWITH_TBB=ON"
@@ -217,12 +225,13 @@ stdenv.mkDerivation (finalAttrs: rec {
   '';
 
   passthru = {
-    inherit python pythonPackages;
+    inherit python pythonPackages isLTS;
 
     withPackages = f: let packages = f pythonPackages; in buildEnv.override { blender = finalAttrs.finalPackage; extraModules = packages; };
 
+    updateScript = ./update.py;
     tests = {
-      render = runCommand "${pname}-test" { } ''
+      render = runCommand "${finalAttrs.finalPackage.pname}-test" { } ''
         set -euo pipefail
 
         export LIBGL_DRIVERS_PATH=${mesa.drivers}/lib/dri
@@ -242,9 +251,8 @@ stdenv.mkDerivation (finalAttrs: rec {
 
         mkdir $out
         for engine in BLENDER_EEVEE CYCLES; do
-          echo "Rendering with $engine..."
           # Beware that argument order matters
-          ${finalAttrs.finalPackage}/bin/blender \
+          arguments=$(cat <<'  ARGS'
             --background \
             -noaudio \
             --factory-startup \
@@ -253,6 +261,18 @@ stdenv.mkDerivation (finalAttrs: rec {
             --engine "$engine" \
             --render-output "$out/$engine" \
             --render-frame 1
+          ARGS)
+
+          echo "Rendering with $engine..."
+
+          # Blender doesn't support headless rendering on EEVEE before 3.4
+          if [ ${if lib.versionOlder version "3.4" then "0" else "1"} -eq 0 ] && [ $engine == "BLENDER_EEVEE" ]
+          then
+            echo "Using xfvb workaround..."
+            eval "${xvfb-run}/bin/xvfb-run ${finalAttrs.finalPackage}/bin/blender $arguments"
+          else
+            eval "${finalAttrs.finalPackage}/bin/blender $arguments"
+          fi
         done
       '';
     };
diff --git a/pkgs/applications/misc/blender/update.py b/pkgs/applications/misc/blender/update.py
new file mode 100755
index 000000000000..63d62450c123
--- /dev/null
+++ b/pkgs/applications/misc/blender/update.py
@@ -0,0 +1,128 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p git python3 nurl python3Packages.packaging
+
+import json
+import subprocess
+import re
+import os
+from packaging.version import parse
+
+# URL *with* trailing slash
+url = "https://projects.blender.org/"
+blender_repo = "blender/blender"
+blender_addons_repo = "blender/blender-addons"
+
+# https://wiki.blender.org/wiki/Reference/Release_Notes
+lts_versions = ["2.83", "2.93", "3.3", "3.6"]
+active_versions = ["3.3", "3.6", "4.0"]
+
+# List of available Blender versions for nixpkgs
+blender_versions = list()
+addon_versions = list()
+index = dict()
+
+
+# Retrieve list of matching major+minor versions from newest to oldest
+def find_versions(repo, version):
+    return re.findall(
+        r"v[0-9.]+$",
+        subprocess.run([
+            "git", "ls-remote", "--tags", "--sort=-version:refname", repo,
+            "v" + version + ".*"
+        ],
+                       capture_output=True,
+                       text=True).stdout, re.MULTILINE)
+
+
+def nix_prefetch_sha256(repo, version, postFetch="", submodules=False):
+    print("Getting sha256 hash for {}, v{}".format(repo, version))
+    command = [
+        'nurl',
+        "--fetcher",
+        "fetchFromGitea",
+        repo,
+        "v" + version,
+        "-H",
+    ]
+    if submodules:
+        command += ["-S"]
+    if postFetch != "":
+        command += ["--arg-str", "postFetch", postFetch]
+    return subprocess.run(command, capture_output=True, text=True).stdout
+
+
+if __name__ == "__main__":
+    # Get the new newest version of both Blender and blender-addons
+    # Also removes the "v" from the beginning of the versions
+    for ver in active_versions:
+        blender_versions.append(
+            find_versions(url + blender_repo, ver)[0].replace("v", ""))
+        addon_versions.append(
+            find_versions(url + blender_addons_repo, ver)[0].replace("v", ""))
+
+    # Encode all information to JSON
+    if blender_versions != addon_versions:
+        raise Exception('''
+            Available latest Blender versions do not line up with latest Addons versions.
+            Check upstream.
+        ''')
+    else:
+        for (version, blender, addon) in zip(active_versions, blender_versions,
+                                             addon_versions):
+            index[version.replace(".", "_")] = {
+                "version": blender,
+                "isLTS": version in lts_versions,
+                "hashes": {
+                    "blender":
+                    nix_prefetch_sha256(
+                        url + blender_repo,
+                        blender,
+                        submodules=(True if parse(version) < parse("3.5") else
+                                    False)),
+                    "addons":
+                    nix_prefetch_sha256(
+                        url + blender_addons_repo, addon,
+                        "patch -p3 -d $out < ${./draco-p2.patch}")
+                }
+            }
+
+    # Print changes
+    print("====== Changes ======\n")
+    d = os.path.dirname(os.path.abspath(__file__))
+    with open(os.path.join(d, 'versions.json'), 'r') as f:
+        changes = ""
+        current = json.load(f)
+
+        # Check for version updates, new versions, and hash mismatches
+        for v in index:
+            if v in current:
+                if index[v]["version"] != current[v]["version"]:
+                    changes += "blender_{}: {} -> {}\n".format(
+                        v, current[v]["version"], index[v]["version"])
+                elif index[v]["hashes"] != current[v]["hashes"]:
+                    changes += "blender_{}: correct hash mismatch\n".format(v)
+                else:
+                    continue
+            else:
+                changes += "blender_{}: init {}\n".format(
+                    v, index[v]["version"])
+
+        # Check if versions removed
+        for v in current:
+            if v not in index:
+                changes += "blender_{}: remove\n".format(v)
+            else:
+                continue
+
+        if changes == "":
+            print("No changes made")
+            exit()
+
+        print(changes)
+    print("=====================")
+
+    # Write file
+    with open(os.path.join(d, 'versions.json'), 'w') as f:
+        print("Writing to versions.json...")
+        json.dump(index, f, indent=4)
+        f.write('\n')
diff --git a/pkgs/applications/misc/blender/versions.json b/pkgs/applications/misc/blender/versions.json
new file mode 100644
index 000000000000..003d01741dd7
--- /dev/null
+++ b/pkgs/applications/misc/blender/versions.json
@@ -0,0 +1,26 @@
+{
+    "3_3": {
+        "version": "3.3.12",
+        "isLTS": true,
+        "hashes": {
+            "blender": "sha256-xTdaUNayIm2SFMhIQSC3IYR9vy3Oh8A/ETHkwosOCPs=",
+            "addons": "sha256-zrdVR1QuKoUdgZpOuQQgpjn2ehKqJ38KfJ0meFR/92s="
+        }
+    },
+    "3_6": {
+        "version": "3.6.5",
+        "isLTS": true,
+        "hashes": {
+            "blender": "sha256-U8z+xjz0vAZ9pUvRpVzcCcXfOvDmpFUPuOkgUvVwNow=",
+            "addons": "sha256-K4jbWuWaXtSjEqbmZC+7SnsNUJCcru1U1HuI4LCuuGM="
+        }
+    },
+    "4_0": {
+      "version": "4.0.1",
+      "isLTS": false,
+      "hashes": {
+          "blender": "sha256-pX5aa1Qlsus3NqDLfzxH3o37JpWqD7ciiQyBoQsE+/s=",
+          "addons": "sha256-NwX7JFaom2RmrYh4yHOzFSjmL9YBEXyRNa+B7xZCevY="
+      }
+    }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d344d4a8aeb..99cad32a58a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30721,13 +30721,15 @@ with pkgs;
 
   bleachbit = callPackage ../applications/misc/bleachbit { };
 
-  blender = callPackage  ../applications/misc/blender {
-    # LLVM 11 crashes when compiling GHOST_SystemCocoa.mm
-    stdenv = if stdenv.isDarwin then llvmPackages_10.stdenv else stdenv;
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
-  };
+  blender = blenderVersions.stable;
+
+  blender-lts = blenderVersions.lts;
+
+  blender-hip = blenderVersions.stable.override { hipSupport = true; };
+
+  blender-hip-lts = blenderVersions.lts.override { hipSupport = true; };
 
-  blender-hip = blender.override { hipSupport = true; };
+  blenderVersions = recurseIntoAttrs (callPackage ../applications/misc/blender { });
 
   blflash = callPackage ../tools/misc/blflash { };
 
