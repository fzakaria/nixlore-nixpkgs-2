From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] root: wrap the executable and patch thisroot.* setxrd.*
Date: Thu, 21 Apr 2022 12:39:46 +0000
Message-ID: <169579.patch.912582db1593@nixpkgs.nixlore.dev>
In-Reply-To: <169579@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579/commits/912582db15933a16acd06280e1b53ef87a3db24d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/root/default.nix             | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 8a95194268c8..8812468203fc 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -8,6 +8,8 @@
 , ftgl
 , gl2ps
 , glew
+, gnugrep
+, gnused
 , gsl
 , lapack
 , libX11
@@ -20,11 +22,14 @@
 , llvm_9
 , lz4
 , xz
+, man
 , openblas
 , pcre
 , nlohmann_json
 , pkg-config
+, procps
 , python
+, which
 , xxHash
 , zlib
 , zstd
@@ -33,6 +38,9 @@
 , libjpeg
 , libtiff
 , libpng
+, patchSourcetimePathCsh
+, patchSourcetimePathFish
+, patchSourcetimePathPosix
 , tbb
 , Cocoa
 , CoreSymbolication
@@ -85,6 +93,9 @@ stdenv.mkDerivation rec {
     libtiff
     libpng
     nlohmann_json
+    patchSourcetimePathCsh
+    patchSourcetimePathFish
+    patchSourcetimePathPosix
     python.pkgs.numpy
     tbb
   ]
@@ -185,6 +196,15 @@ stdenv.mkDerivation rec {
         --set PYTHONPATH "$out/lib" \
         --set ${lib.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH "$out/lib"
     done
+
+    # Make ldd and sed available to the ROOT executable
+    wrapProgram "$out/bin/root" --prefix PATH : "${lib.makeBinPath [ gnused stdenv.cc.libc ]}"
+
+    # Patch thisroot.{sh,csh,fish} setxrd.{sh,csh}
+    patchSourcetimePathPosix "$out/bin/thisroot.sh" "${lib.makeBinPath [ gnugrep gnused man procps which ]}"
+    patchSourcetimePathCsh "$out/bin/thisroot.csh" "${lib.makeBinPath [ gnugrep gnused man which ]}"
+    patchSourcetimePathFish "$out/bin/thisroot.fish" "${lib.makeBinPath [ man which]}"
+    patchSourcetimePathPosix "$out/bin/setxrd.sh" "${lib.makeBinPath [ gnused man which ]}"
   '';
 
   setupHook = ./setup-hook.sh;
