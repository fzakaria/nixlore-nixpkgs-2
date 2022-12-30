From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] julia: Separate nixpkgs julia package collection from upstream one to avoid collisions
Date: Fri, 30 Dec 2022 17:02:15 +0000
Message-ID: <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/8918dcc7e90e5c164a0f5b7bba9dc9f640d992eb
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/julia/build-env.nix |   7 +-
 .../compilers/julia/build-julia-package.nix   |  36 +-
 .../compilers/julia/with-packages.nix         |  21 +-
 pkgs/development/julia-modules/default.nix    | 330 +++++++++++-------
 pkgs/development/julia-modules/julia2nix.jl   |   3 +-
 pkgs/top-level/julia-packages.nix             |   4 +-
 6 files changed, 258 insertions(+), 143 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
index be2b7c59f7a0..36454e9f303c 100644
--- a/pkgs/development/compilers/julia/build-env.nix
+++ b/pkgs/development/compilers/julia/build-env.nix
@@ -2,12 +2,11 @@
 , makeWrapper
 , extraPackages ? []
 , julia
-, computeRequiredJuliaPackages
 }:
 
 buildEnv {
     name = "julia-env";
-    paths = computeRequiredJuliaPackages extraPackages;
+    paths = extraPackages;
 
     nativeBuildInputs = [ makeWrapper ];
 
@@ -22,8 +21,8 @@ buildEnv {
     # backends.
     postBuild = ''
       makeWrapper ${julia}/bin/julia $out/bin/julia \
-        --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
-        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia" \
+        --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/upstream/packages:$out/share/julia/nixpkgs/packages" \
+        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia/upstream:$out/share/julia/nixpkgs" \
         --set FONTCONFIG_FILE "/etc/fonts/fonts.conf" \
         --set GDK_BACKEND "x11,*"
     '';
diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index 78870ddf4006..f82ed47d939b 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -48,6 +48,10 @@
 # differ from the rest of the packages in that they don't get compiled
 # and the package providing it expect to find them in a specific location.
 , isJuliaArtifact ? false
+
+# Relative path from $out/share/julia to avoid name clashes between
+# packages provided by nixpkgs and upstream ones added by the user.
+, packageCollection ? "nixpkgs"
 , ... } @ attrs:
 
 let
@@ -82,6 +86,8 @@ in stdenv.mkDerivation ({
   # Julia Artifacts need to be treated specially.
   isJuliaArtifact = isJuliaArtifact;
 
+  inherit packageCollection;
+
   inherit src;
 
   inherit dontPatch patches patchPhase;
@@ -119,25 +125,27 @@ in stdenv.mkDerivation ({
   buildPhase = if isJuliaArtifact then ''
     runHook preBuild
 
-    mkdir -p $out/share/julia/artifacts/${attrs.juliaPath}
-    cp -r * $out/share/julia/artifacts/${attrs.juliaPath}
+    mkdir -p $out/share/julia/${packageCollection}/artifacts/${attrs.juliaPath}
+    cp -r * $out/share/julia/${packageCollection}/artifacts/${attrs.juliaPath}
 
     runHook postBuild
   '' else ''
     runHook preBuild
 
-    mkdir -p $out/share/julia/packages/${attrs.pname}
-    cp -r * $out/share/julia/packages/${attrs.pname}
+    mkdir -p $out/share/julia/${packageCollection}/packages/${attrs.pname}
+    cp -r * $out/share/julia/${packageCollection}/packages/${attrs.pname}
+    # 'Pkg' searches in 'packageName/slug' which is stored in the attribute 'juliaPath'
+    ln -s $out/share/julia/${packageCollection}/packages/${attrs.pname} $out/share/julia/${packageCollection}/packages/${attrs.juliaPath}
 
-    export JULIA_LOAD_PATH=$out/share/julia/packages:${juliaLoadPath}:$JULIA_LOAD_PATH
-    export JULIA_DEPOT_PATH=$out/share/julia:${julia}/share/julia:${juliaDepotPath}
+    export JULIA_LOAD_PATH=$out/share/julia/${packageCollection}/packages:${juliaLoadPath}:$JULIA_LOAD_PATH
+    export JULIA_DEPOT_PATH=$out/share/julia/${packageCollection}:${julia}/share/julia:${juliaDepotPath}
 
-    mkdir -p $out/share/julia/artifacts
-    for path in ${lib.concatMapStringsSep " " (p: p + "/share/julia/artifacts/*") juliaArtifacts}; do
-        ln -s $path $out/share/julia/artifacts/$(basename $path);
+    mkdir -p $out/share/julia/${packageCollection}/artifacts
+    for path in ${lib.concatMapStringsSep " " (p: p + "/share/julia/${packageCollection}/artifacts/*") juliaArtifacts}; do
+        ln -s $path $out/share/julia/${packageCollection}/artifacts/$(basename $path);
     done
 
-    pushd $out/share/julia/packages/${attrs.pname}
+    pushd $out/share/julia/${packageCollection}/packages/${attrs.pname}
     if [[ -f ./deps/build.jl ]]; then
       pushd deps
       $NIX_JULIA_PRECMD julia -- build.jl
@@ -147,8 +155,8 @@ in stdenv.mkDerivation ({
     popd
 
     # these may cause collisions
-    rm -r $out/share/julia/logs || true
-    rm -r $out/share/julia/scratchspaces || true
+    rm -r $out/share/julia/${packageCollection}/logs || true
+    rm -r $out/share/julia/${packageCollection}/scratchspaces || true
 
     runHook postBuild
   '';
@@ -158,8 +166,8 @@ in stdenv.mkDerivation ({
 
   # Patch interpreter of bundled binary files
   postFixup = if isJuliaArtifact  then ''
-    if [[ -d "$out"/share/julia/artifacts/${attrs.juliaPath}/bin ]]; then
-      for fn in $(echo $out/share/julia/artifacts/${attrs.juliaPath}/bin/*); do
+    if [[ -d "$out"/share/julia/${packageCollection}/artifacts/${attrs.juliaPath}/bin ]]; then
+      for fn in $out/share/julia/${packageCollection}/artifacts/${attrs.juliaPath}/bin/*; do
           isELF $fn && patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $fn || true
       done;
     fi
diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
index b4034edd477a..6f51d5748143 100644
--- a/pkgs/development/compilers/julia/with-packages.nix
+++ b/pkgs/development/compilers/julia/with-packages.nix
@@ -13,6 +13,7 @@
 #         name = "julia-bin-1.8.3-Tokenize-0.5.25.tar.gz";
 #         sha256 = "00437718f09d81958e86c2131f3f8b63e0975494e505f6c7b62f872a5a102f51";
 #       };
+#       juliaPath = "Tokenize/d4Pxs";
 #     }
 #
 #     { pname = "CSTParser";
@@ -22,6 +23,7 @@
 #         name = "julia-bin-1.8.3-CSTParser-3.3.6.tar.gz";
 #         sha256 = "647fc5588cb87362d216401a0a4124d41b80a85618a94098a737ad38ae5786c4";
 #       };
+#       juliaPath = "CSTParser/VcYj6";
 #       requiredJuliaPackages = [ Tokenize ];
 #     }
 #   ])
@@ -36,24 +38,33 @@
 #
 # Packages artifacts are specified in a similar way with the addition of the
 # `isArtifact` attribute. This is so because they need to be treated differently.
+# The attribute 'juliaPath' is the relative path in the collection of packages
+# and is calculated by Julia's package manager and uniquely identify a package.
 
 let juliaPackages = lib.recurseIntoAttrs
       (callPackage ../../../top-level/julia-packages.nix { inherit julia; }).pkgs;
 
+    dropDuplicates = nixPkgsList: upPkgsList:
+      let isInNixList = p: lib.elem p.juliaPath nixPkgsPath;
+          nixPkgsPath = builtins.catAttrs "juliaPath" nixPkgsList;
+      in lib.foldl' (acc: e: if isInNixList e then acc else acc ++ [ e ]) nixPkgsList upPkgsList;
+
     withPackages = nix: upstream:
       let nixPackages = (nix juliaPackages);
-          upstreamPackages = (packagesFromUpstream upstreamPkgsList);
-
           packagesFromUpstream = ps: builtins.map (p: upstreamPkgs."${p.pname}") ps;
 
+          juliaUpstreamPackagesFromList = pkgsList:
+            lib.foldr (p: a: a // { ${p.pname} = juliaPackages.buildJuliaPackage (p // { packageCollection = "upstream"; }); }) {} pkgsList;
+
+          upstreamPackages = (packagesFromUpstream upstreamPkgsList);
+
           upstreamPkgsList = upstream upstreamPkgs;
 
-          upstreamPkgs = juliaPackages.juliaPackagesFromList upstreamPkgsList;
+          upstreamPkgs = juliaUpstreamPackagesFromList upstreamPkgsList;
 
       in callPackage ./build-env.nix {
         inherit julia;
-        extraPackages = lib.unique nixPackages ++ upstreamPackages;
-        computeRequiredJuliaPackages = juliaPackages.computeRequiredJuliaPackages;
+        extraPackages = dropDuplicates (juliaPackages.computeRequiredJuliaPackages nixPackages) upstreamPackages;
       };
 
     juliaWithPkgs = julia.overrideAttrs (finalAttrs: previousAttrs:
diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index dd81e717161b..a3bd98d91181 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -11,7 +11,6 @@
 with juliaPkgs;
 
 [
-
   {
     pname = "FFMPEG";
     version = "0.4.1";
@@ -20,6 +19,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-FFMPEG-0.4.1.tar.gz";
       sha256 = "e3c13cd62b476d4638b9271332ccca903deb829576d8ac6f9cee3dc6209318d6";
     };
+    juliaPath = "FFMPEG/OUpap";
     requiredJuliaPackages = [ FFMPEG_jll ];
   }
 
@@ -31,6 +31,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Wayland_protocols_jll-1.25.0+0.tar.gz";
       sha256 = "7e6133000253b9066311b5ce98a0f3decc8c97e2ab1c9dc2f6ef81c6b33f4c6a";
     };
+    juliaPath = "Wayland_protocols_jll/8doWg";
     requiredJuliaPackages = [ Wayland_protocols_jll-Wayland_protocols JLLWrappers ];
   }
 
@@ -54,6 +55,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xcb_util_renderutil_jll-0.3.9+1.tar.gz";
       sha256 = "22da963a00938e6c5d4f5c80b1472f4b3f2e7588fbf40f6ea594530e9319fe88";
     };
+    juliaPath = "Xorg_xcb_util_renderutil_jll/poxfx";
     requiredJuliaPackages = [ Xorg_xcb_util_renderutil_jll-Xorg_xcb_util_renderutil JLLWrappers Xorg_xcb_util_jll ];
   }
 
@@ -77,7 +79,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Scratch-1.1.1.tar.gz";
       sha256 = "04bdfbd7c1b39398c56d4679eb9748a175d46432b6242e72836a10f5684eb9cb";
     };
-
+    juliaPath = "Scratch/u24Rl";
   }
 
   {
@@ -88,6 +90,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-ColorTypes-0.11.4.tar.gz";
       sha256 = "c9814b302c7a1f0aa048c16fdae0f4699277d67a6fad72765cb7c723252ccfb9";
     };
+    juliaPath = "ColorTypes/1dGw6";
     requiredJuliaPackages = [ FixedPointNumbers ];
   }
 
@@ -99,6 +102,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-JpegTurbo_jll-2.1.2+0.tar.gz";
       sha256 = "082f100ff9ec1dfd144cfc182dd0511ba750dc031aaeb89196b0ba0c7edaa42c";
     };
+    juliaPath = "JpegTurbo_jll/x2k7x";
     requiredJuliaPackages = [ JpegTurbo_jll-JpegTurbo JLLWrappers ];
   }
 
@@ -122,7 +126,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-IrrationalConstants-0.1.1.tar.gz";
       sha256 = "8f8e79fe3fdcb9b17461ccd9ec87b5a64e4d97c9ef4995c3f0b92697cd17f928";
     };
-
+    juliaPath = "IrrationalConstants/wgoLP";
   }
 
   {
@@ -133,6 +137,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-x265_jll-3.5.0+0.tar.gz";
       sha256 = "1d0576f631acbe9acac59f6d58e61f8e6d0d8147989ce6df978554b83db694ce";
     };
+    juliaPath = "x265_jll/9auB3";
     requiredJuliaPackages = [ x265_jll-x265 JLLWrappers ];
   }
 
@@ -156,17 +161,19 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Showoff-1.0.3.tar.gz";
       sha256 = "8a6dd1233f30ab71dc04598f06c3732a34cb985ce7cb86ac2e17235895b00675";
     };
+    juliaPath = "Showoff/ZtTt9";
     requiredJuliaPackages = [ Grisu ];
   }
 
   {
     pname = "Plots";
-    version = "1.38.0";
+    version = "1.38.1";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/91a5bcdd-55d7-5caf-9e0b-520d859cae80/513084afca53c9af3491c94224997768b9af37e8";
-      name = "julia-bin-1.8.3-Plots-1.38.0.tar.gz";
-      sha256 = "a3a059e071bef8960aa786c77e0b303b5144295f21e4e5181f87879719848b55";
+      url = "https://pkg.julialang.org/package/91a5bcdd-55d7-5caf-9e0b-520d859cae80/02ecc6a3427e7edfff1cebcf66c1f93dd77760ec";
+      name = "julia-bin-1.8.3-Plots-1.38.1.tar.gz";
+      sha256 = "8e9d25c0dde47a043b2d003ed51505fe5ff4b9f1dc1186164c10e9c865717bea";
     };
+    juliaPath = "Plots/nqFaB";
     requiredJuliaPackages = [ Showoff GR FixedPointNumbers JLFzf Unzip RecipesPipeline LaTeXStrings PlotUtils SnoopPrecompile JSON StatsBase RelocatableFolders Scratch Latexify Preferences FFMPEG Measures RecipesBase UnicodeFun PlotThemes Contour Reexport Requires NaNMath ];
   }
 
@@ -178,6 +185,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-libfdk_aac_jll-2.0.2+0.tar.gz";
       sha256 = "5f8b4205b93021abbe1a47559ae77d00381145d38c08555d75e362a576c87266";
     };
+    juliaPath = "libfdk_aac_jll/kXZGf";
     requiredJuliaPackages = [ libfdk_aac_jll-libfdk_aac JLLWrappers ];
   }
 
@@ -201,6 +209,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Graphite2_jll-1.3.14+0.tar.gz";
       sha256 = "d77d43daa270150a19dd5b3b99eb408765c8282434f22cecf0cffdbc61d145a6";
     };
+    juliaPath = "Graphite2_jll/UCYC8";
     requiredJuliaPackages = [ Graphite2_jll-Graphite2 JLLWrappers ];
   }
 
@@ -218,25 +227,26 @@ with juliaPkgs;
 
   {
     pname = "GR_jll";
-    version = "0.71.2+0";
+    version = "0.71.3+0";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/d2c73de3-f751-5644-a686-071e5b155ba9/64ef06fa8f814ff0d09ac31454f784c488e22b29";
-      name = "julia-bin-1.8.3-GR_jll-0.71.2+0.tar.gz";
-      sha256 = "18ce23ccabd71f7e95d08d00cbee6ff7f924a1fd38fd6152f9787b8916430bf0";
+      url = "https://pkg.julialang.org/package/d2c73de3-f751-5644-a686-071e5b155ba9/5982b5e20f97bff955e9a2343a14da96a746cd8c";
+      name = "julia-bin-1.8.3-GR_jll-0.71.3+0.tar.gz";
+      sha256 = "a6b9b9a52ce436cc30836946908651985061f7236308e75a889e6651baaaddf0";
     };
+    juliaPath = "GR_jll/cIPwk";
     requiredJuliaPackages = [ GR_jll-GR Fontconfig_jll Pixman_jll FFMPEG_jll JpegTurbo_jll Qt5Base_jll Cairo_jll Libtiff_jll GLFW_jll JLLWrappers Bzip2_jll libpng_jll ];
   }
 
   {
     pname = "GR_jll-GR";
-    version = "0.71.2+0";
+    version = "0.71.3+0";
     src = fetchurl {
-      url = "https://github.com/JuliaBinaryWrappers/GR_jll.jl/releases/download/GR-v0.71.2+0/GR.v0.71.2.x86_64-linux-gnu-cxx11.tar.gz";
-      name = "julia-bin-1.8.3-GR_jll-GR-0.71.2+0.tar.gz";
-      sha256 = "6e777b3e0973a444a3835e5b83faa45889b17f2c74b53bf68a22da2298f41b09";
+      url = "https://github.com/JuliaBinaryWrappers/GR_jll.jl/releases/download/GR-v0.71.3+0/GR.v0.71.3.x86_64-linux-gnu-cxx11.tar.gz";
+      name = "julia-bin-1.8.3-GR_jll-GR-0.71.3+0.tar.gz";
+      sha256 = "741e192c26d711e02348eeceb7bf2196eb42f6b1d1f062149709a44f182dba8c";
     };
     isJuliaArtifact = true;
-    juliaPath = "72345d29248fca1d7bb7cf948aca75230e57484a";
+    juliaPath = "6a3de36bd8bda4ed3646da6bb4cebda1131fa52a";
   }
 
   {
@@ -247,6 +257,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-libass_jll-0.15.1+0.tar.gz";
       sha256 = "41bddf6ef23a51c0a0009f7bb79f6876a53f9024c2358346b31412c91d8602e4";
     };
+    juliaPath = "libass_jll/SaaQW";
     requiredJuliaPackages = [ libass_jll-libass JLLWrappers Bzip2_jll FreeType2_jll HarfBuzz_jll FriBidi_jll ];
   }
 
@@ -270,6 +281,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-XML2_jll-2.10.3+0.tar.gz";
       sha256 = "46205de4d767d08bc4f85eef262a4bba145b0d86b121695060f199b5119c7672";
     };
+    juliaPath = "XML2_jll/nyZEZ";
     requiredJuliaPackages = [ XML2_jll-XML2 JLLWrappers Libiconv_jll ];
   }
 
@@ -293,6 +305,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Pixman_jll-0.40.1+0.tar.gz";
       sha256 = "e6de6995281e0cf462290879e4c09f0db15ca031772987d3aa0c29a5408ed063";
     };
+    juliaPath = "Pixman_jll/DlzfC";
     requiredJuliaPackages = [ Pixman_jll-Pixman JLLWrappers ];
   }
 
@@ -316,6 +329,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libmount_jll-2.35.0+0.tar.gz";
       sha256 = "c80953feb62a004cc6a87b1be8ac7733948868d146854e5d6c58bb63f4eb5a09";
     };
+    juliaPath = "Libmount_jll/rWyXf";
     requiredJuliaPackages = [ Libmount_jll-Libmount JLLWrappers ];
   }
 
@@ -339,6 +353,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXext_jll-1.3.4+4.tar.gz";
       sha256 = "b18902c561e33ac61d044b5ac7617f5f58261345b14e9d5456506f0cef6b3037";
     };
+    juliaPath = "Xorg_libXext_jll/2vwNw";
     requiredJuliaPackages = [ Xorg_libXext_jll-Xorg_libXext JLLWrappers Xorg_libX11_jll ];
   }
 
@@ -362,6 +377,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-JSON-0.21.3.tar.gz";
       sha256 = "b4460b9387d322538fc68f2e63a858a62a7af96a44e4a7d650073d5ea93c2977";
     };
+    juliaPath = "JSON/NeJ9k";
     requiredJuliaPackages = [ Parsers ];
   }
 
@@ -373,6 +389,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LERC_jll-3.0.0+1.tar.gz";
       sha256 = "1eb83e55152d8d71394c7f20a6c496d279526ab45405d8b5a416be0a60a3264f";
     };
+    juliaPath = "LERC_jll/1D0hs";
     requiredJuliaPackages = [ LERC_jll-LERC JLLWrappers ];
   }
 
@@ -390,12 +407,13 @@ with juliaPkgs;
 
   {
     pname = "Latexify";
-    version = "0.15.17";
+    version = "0.15.18";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/23fbe1c1-3f47-55db-b15f-69d7ec21a316/ab9aa169d2160129beb241cb2750ca499b4e90e9";
-      name = "julia-bin-1.8.3-Latexify-0.15.17.tar.gz";
-      sha256 = "dab804bcbf0524dcd57fa474e5c7a21f0c0e0ed35f9764c88dfeef9a0fe57706";
+      url = "https://pkg.julialang.org/package/23fbe1c1-3f47-55db-b15f-69d7ec21a316/2422f47b34d4b127720a18f86fa7b1aa2e141f29";
+      name = "julia-bin-1.8.3-Latexify-0.15.18.tar.gz";
+      sha256 = "d171bf508097c7a86c9c4a07a32b55d3cb50174e462ceef2f62aa3b471c8c965";
     };
+    juliaPath = "Latexify/wTEwj";
     requiredJuliaPackages = [ OrderedCollections Formatting LaTeXStrings Requires MacroTools ];
   }
 
@@ -407,6 +425,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Gettext_jll-0.21.0+0.tar.gz";
       sha256 = "ff242d370a2352679577f9ab7c122f8340ab5715e5fbc2d8bec7edffd5b4fe42";
     };
+    juliaPath = "Gettext_jll/5wIPp";
     requiredJuliaPackages = [ Gettext_jll-Gettext JLLWrappers XML2_jll Libiconv_jll ];
   }
 
@@ -430,7 +449,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Preferences-1.3.0.tar.gz";
       sha256 = "9b83524ea9b95060e7d99a4b9133a8015d275f3245e2807da4be9e71f5ebda2c";
     };
-
+    juliaPath = "Preferences/VmJXL";
   }
 
   {
@@ -441,30 +460,31 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-TensorCore-0.1.1.tar.gz";
       sha256 = "0b7072644504ab7504ad7f7cea01ab130048c85646a082ef2b7a924028fcc2ca";
     };
-
+    juliaPath = "TensorCore/77QBu";
   }
 
   {
     pname = "Wayland_jll";
-    version = "1.19.0+0";
+    version = "1.21.0+0";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/a2964d1f-97da-50d4-b82a-358c7fce9d89/3e61f0b86f90dacb0bc0e73a0c5a83f6a8636e23";
-      name = "julia-bin-1.8.3-Wayland_jll-1.19.0+0.tar.gz";
-      sha256 = "381486c85386bf7f8907b11cd8850855bbe9ebc4d9e7bc732a4d40254064f2c7";
+      url = "https://pkg.julialang.org/package/a2964d1f-97da-50d4-b82a-358c7fce9d89/ed8d92d9774b077c53e1da50fd81a36af3744c1c";
+      name = "julia-bin-1.8.3-Wayland_jll-1.21.0+0.tar.gz";
+      sha256 = "4e339de312efd223e30d0b34a44f76e8fc46c9cacc4e0f3d27b9abfb2f9fd26e";
     };
+    juliaPath = "Wayland_jll/AzoWl";
     requiredJuliaPackages = [ Wayland_jll-Wayland JLLWrappers XML2_jll Expat_jll Libffi_jll ];
   }
 
   {
     pname = "Wayland_jll-Wayland";
-    version = "1.19.0+0";
+    version = "1.21.0+0";
     src = fetchurl {
-      url = "https://github.com/JuliaBinaryWrappers/Wayland_jll.jl/releases/download/Wayland-v1.19.0+0/Wayland.v1.19.0.x86_64-linux-gnu.tar.gz";
-      name = "julia-bin-1.8.3-Wayland_jll-Wayland-1.19.0+0.tar.gz";
-      sha256 = "aa89d78fa2dcd1c46055706848a152a8dab1c703b182a7f5d12290d961646f38";
+      url = "https://github.com/JuliaBinaryWrappers/Wayland_jll.jl/releases/download/Wayland-v1.21.0+0/Wayland.v1.21.0.x86_64-linux-gnu.tar.gz";
+      name = "julia-bin-1.8.3-Wayland_jll-Wayland-1.21.0+0.tar.gz";
+      sha256 = "1b2b83f26fd08653fab95673059cb76643426d0424cfd0923a4517d702c49909";
     };
     isJuliaArtifact = true;
-    juliaPath = "3c7eef5f322b19cd4b5db6b21f8cafda87b8b26c";
+    juliaPath = "74fd55820a62aa47ebf4d942aa59096980a1851d";
   }
 
   {
@@ -475,6 +495,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Zstd_jll-1.5.2+0.tar.gz";
       sha256 = "718e863b19f82fc3a7ccc8ad822e1278fb77998c454f67a17a58847f0cf7a2aa";
     };
+    juliaPath = "Zstd_jll/qVDWi";
     requiredJuliaPackages = [ Zstd_jll-Zstd JLLWrappers ];
   }
 
@@ -498,6 +519,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Qt5Base_jll-5.15.3+2.tar.gz";
       sha256 = "4165adc81bba0190a210fdae74843adcc981f45f8f7fc03ef4f233e91290c69c";
     };
+    juliaPath = "Qt5Base_jll/RCHuc";
     requiredJuliaPackages = [ Qt5Base_jll-Qt5Base Libglvnd_jll Xorg_libxcb_jll Xorg_xcb_util_image_jll xkbcommon_jll Fontconfig_jll JLLWrappers Xorg_xcb_util_wm_jll Glib_jll Xorg_xcb_util_renderutil_jll OpenSSL_jll Xorg_libXext_jll Xorg_xcb_util_keysyms_jll ];
   }
 
@@ -521,7 +543,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LoggingExtras-1.0.0.tar.gz";
       sha256 = "12c5b41247f6b003938315e78a9e76ea9c8adbe9638546794291318f54999294";
     };
-
+    juliaPath = "LoggingExtras/5k9PW";
   }
 
   {
@@ -532,6 +554,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xtrans_jll-1.4.0+3.tar.gz";
       sha256 = "01510ec6314908383dc8fe7095ad78efb350d171017a7c331ee354aed57e652a";
     };
+    juliaPath = "Xorg_xtrans_jll/E34UR";
     requiredJuliaPackages = [ Xorg_xtrans_jll-Xorg_xtrans JLLWrappers ];
   }
 
@@ -555,6 +578,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Expat_jll-2.4.8+0.tar.gz";
       sha256 = "bbccff6090a51865b73c56d7201e0fe18cca827b736ddfd3879cfb08dfac215e";
     };
+    juliaPath = "Expat_jll/34w3j";
     requiredJuliaPackages = [ Expat_jll-Expat JLLWrappers ];
   }
 
@@ -578,6 +602,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-OpenSSL_jll-1.1.19+0.tar.gz";
       sha256 = "da6aa869c3dda953da6a81c7750678c3a73e0918aafa95b5feed70afd6b375b0";
     };
+    juliaPath = "OpenSSL_jll/xqxRS";
     requiredJuliaPackages = [ OpenSSL_jll-OpenSSL JLLWrappers ];
   }
 
@@ -601,7 +626,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-BitFlags-0.1.7.tar.gz";
       sha256 = "11335b2cacb4469bf60ba191edcd5e2a9d413925b7d24f5ed98c60bb27140bfb";
     };
-
+    juliaPath = "BitFlags/54Sfp";
   }
 
   {
@@ -612,6 +637,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Opus_jll-1.3.2+0.tar.gz";
       sha256 = "0c3dee31b84b4d2d9cfb88941627a2ad8ebb4f73e69cc9cd52b3f8cef9023fb6";
     };
+    juliaPath = "Opus_jll/95MxB";
     requiredJuliaPackages = [ Opus_jll-Opus JLLWrappers ];
   }
 
@@ -635,6 +661,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-SpecialFunctions-2.1.7.tar.gz";
       sha256 = "49e8326e94e05e108418233b4a64c9f71ef96795e7275afe2e748b3dfe7a50cd";
     };
+    juliaPath = "SpecialFunctions/hefUc";
     requiredJuliaPackages = [ IrrationalConstants ChainRulesCore LogExpFunctions OpenSpecFun_jll ];
   }
 
@@ -646,6 +673,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-xkbcommon_jll-1.4.1+0.tar.gz";
       sha256 = "cbf7734af0ae9f763718d4a093a9e833277870084481f7c0b4c1d54176baad8f";
     };
+    juliaPath = "xkbcommon_jll/yDZa2";
     requiredJuliaPackages = [ xkbcommon_jll-xkbcommon JLLWrappers Xorg_libxcb_jll Xorg_xkeyboard_config_jll Wayland_jll Wayland_protocols_jll ];
   }
 
@@ -669,6 +697,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xcb_util_keysyms_jll-0.4.0+1.tar.gz";
       sha256 = "ad83e916d3594205f8cce93eb2934c21a3f80582084ce178dd8ca87feee5b40d";
     };
+    juliaPath = "Xorg_xcb_util_keysyms_jll/bpB5I";
     requiredJuliaPackages = [ Xorg_xcb_util_keysyms_jll-Xorg_xcb_util_keysyms JLLWrappers Xorg_xcb_util_jll ];
   }
 
@@ -692,6 +721,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-FFMPEG_jll-4.4.2+2.tar.gz";
       sha256 = "f4a357ad3761f1619c5be9fe55cde4c9fe4a37efbe97e477a3cf3a4559945b27";
     };
+    juliaPath = "FFMPEG_jll/OCtN5";
     requiredJuliaPackages = [ FFMPEG_jll-FFMPEG LAME_jll Opus_jll FriBidi_jll x264_jll libaom_jll FreeType2_jll libvorbis_jll JLLWrappers x265_jll Bzip2_jll libass_jll libfdk_aac_jll Ogg_jll OpenSSL_jll ];
   }
 
@@ -715,6 +745,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-ColorSchemes-3.20.0.tar.gz";
       sha256 = "d866cd3100afdaf82f6d2d592fdcce1e6251e39e6a35ba932db830e69475faae";
     };
+    juliaPath = "ColorSchemes/NiGkg";
     requiredJuliaPackages = [ ColorTypes ColorVectorSpace Colors SnoopPrecompile FixedPointNumbers ];
   }
 
@@ -726,6 +757,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Bzip2_jll-1.0.8+0.tar.gz";
       sha256 = "8dc8168ec6d51a3e46ac394fee2f71ec181c8ac00956d545f9a43f9ecc080888";
     };
+    juliaPath = "Bzip2_jll/iOonP";
     requiredJuliaPackages = [ Bzip2_jll-Bzip2 JLLWrappers ];
   }
 
@@ -749,7 +781,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Pipe-1.3.0.tar.gz";
       sha256 = "323b8ece182c7320e36f3693c3e1945fb534298b59738eb22752f26b9b59a9b4";
     };
-
+    juliaPath = "Pipe/5PIGG";
   }
 
   {
@@ -760,6 +792,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Parsers-2.5.2.tar.gz";
       sha256 = "14312b64c643ec179cc8bd000ad3d37f543a75f31cdc612301ae0916babdee4a";
     };
+    juliaPath = "Parsers/gi2J3";
     requiredJuliaPackages = [ SnoopPrecompile ];
   }
 
@@ -771,6 +804,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libgcrypt_jll-1.8.7+0.tar.gz";
       sha256 = "0ae318c5a6225f538a8cd2e81068bfd0d7f90ab4dfa019c662b55c6fa6059852";
     };
+    juliaPath = "Libgcrypt_jll/D1hWQ";
     requiredJuliaPackages = [ Libgcrypt_jll-Libgcrypt JLLWrappers Libgpg_error_jll ];
   }
 
@@ -794,7 +828,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-SimpleBufferStream-1.1.0.tar.gz";
       sha256 = "0701eeaaf00acc0f850180d83bd29744ef87e7939fc05b571b799206d2580f2e";
     };
-
+    juliaPath = "SimpleBufferStream/N1BA4";
   }
 
   {
@@ -805,6 +839,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xkbcomp_jll-1.4.2+4.tar.gz";
       sha256 = "1cc5b33917297ac61a32c956aaa65443cbcb0ae8ba6e9893ddf8c6a885ada45f";
     };
+    juliaPath = "Xorg_xkbcomp_jll/x2BKy";
     requiredJuliaPackages = [ Xorg_xkbcomp_jll-Xorg_xkbcomp JLLWrappers Xorg_libxkbfile_jll ];
   }
 
@@ -828,17 +863,19 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-RelocatableFolders-1.0.0.tar.gz";
       sha256 = "4902a2c47defeabf24f925c245abee6f434fa54064ce7abbc2858a0a1553cc2a";
     };
+    juliaPath = "RelocatableFolders/xuLyx";
     requiredJuliaPackages = [ Scratch ];
   }
 
   {
     pname = "GR";
-    version = "0.71.2";
+    version = "0.71.3";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/28b8d3ca-fb5f-59d9-8090-bfdbd6d07a71/bcc737c4c3afc86f3bbc55eb1b9fabcee4ff2d81";
-      name = "julia-bin-1.8.3-GR-0.71.2.tar.gz";
-      sha256 = "46a54ae89749498e01d8964c0678934fd50decf07842ed9b061f2388868ab038";
+      url = "https://pkg.julialang.org/package/28b8d3ca-fb5f-59d9-8090-bfdbd6d07a71/387d2b8b3ca57b791633f0993b31d8cb43ea3292";
+      name = "julia-bin-1.8.3-GR-0.71.3.tar.gz";
+      sha256 = "fcf1a1134bcd57ab2ad8d99d3861e5b053455f8c396949fe7b0b7c1f200fd701";
     };
+    juliaPath = "GR/I1aTM";
     requiredJuliaPackages = [ HTTP JSON Preferences GR_jll ];
   }
 
@@ -850,6 +887,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-HarfBuzz_jll-2.8.1+1.tar.gz";
       sha256 = "2712483763bcc49b2eecce342a362320ea7fac559776eab1875bdc957caff2f9";
     };
+    juliaPath = "HarfBuzz_jll/zavaV";
     requiredJuliaPackages = [ HarfBuzz_jll-HarfBuzz JLLWrappers Libffi_jll Cairo_jll FreeType2_jll Glib_jll Fontconfig_jll Graphite2_jll ];
   }
 
@@ -873,6 +911,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-PlotThemes-3.1.0.tar.gz";
       sha256 = "27332d0c73b678387540a406380e3f9e4d817f149ff33421ef4c2b30404ab620";
     };
+    juliaPath = "PlotThemes/0cAsq";
     requiredJuliaPackages = [ PlotUtils ];
   }
 
@@ -884,7 +923,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Contour-0.6.2.tar.gz";
       sha256 = "e9e9157c2f5364dda8580d3a04e6261dd1cf8c67ba498a34fb939de97c0f6259";
     };
-
+    juliaPath = "Contour/vp3dS";
   }
 
   {
@@ -895,6 +934,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xkeyboard_config_jll-2.27.0+4.tar.gz";
       sha256 = "fc69cad08246944454f1636e1f2c85fb55e6e24ae31ddb18027226fca0ab8093";
     };
+    juliaPath = "Xorg_xkeyboard_config_jll/1s8HN";
     requiredJuliaPackages = [ Xorg_xkeyboard_config_jll-Xorg_xkeyboard_config JLLWrappers Xorg_xkbcomp_jll ];
   }
 
@@ -918,7 +958,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-FixedPointNumbers-0.8.4.tar.gz";
       sha256 = "e6cde9b49ddd755fb679afa722add76e35cd0533fd6300442afdafef172e6cb7";
     };
-
+    juliaPath = "FixedPointNumbers/HAGk2";
   }
 
   {
@@ -929,6 +969,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXrandr_jll-1.5.2+4.tar.gz";
       sha256 = "8c3f62fd8ee32108c0ebde654ade3b90743cbb8c8577eceb3ba67bc11935e3d2";
     };
+    juliaPath = "Xorg_libXrandr_jll/J277R";
     requiredJuliaPackages = [ Xorg_libXrandr_jll-Xorg_libXrandr JLLWrappers Xorg_libXext_jll Xorg_libXrender_jll ];
   }
 
@@ -952,7 +993,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-DataAPI-1.14.0.tar.gz";
       sha256 = "7324c7b366e2e5beb00c75e407fcd63358c65c3b735dbef1b87d530ee7e07c84";
     };
-
+    juliaPath = "DataAPI/HH4mS";
   }
 
   {
@@ -963,6 +1004,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libtiff_jll-4.4.0+0.tar.gz";
       sha256 = "3b32602ec0549de9c97d08a3a460f6d7737e5d3a52459c4c1a46921a37a239f6";
     };
+    juliaPath = "Libtiff_jll/5VD1s";
     requiredJuliaPackages = [ Libtiff_jll-Libtiff JLLWrappers JpegTurbo_jll LERC_jll Zstd_jll ];
   }
 
@@ -986,17 +1028,18 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Measures-0.3.2.tar.gz";
       sha256 = "3586a459ff4347efb12c49942cbb8132314c58a500ec441e9b1c473cbf8981d0";
     };
-
+    juliaPath = "Measures/PKOxJ";
   }
 
   {
     pname = "RecipesBase";
-    version = "1.3.2";
+    version = "1.3.3";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/3cdcf5f2-1ef4-517c-9805-6587b60abb01/18c35ed630d7229c5584b945641a73ca83fb5213";
-      name = "julia-bin-1.8.3-RecipesBase-1.3.2.tar.gz";
-      sha256 = "884d106bad1dc4dcc3c9416eb735d4f5a770c485db659f7bc960b0608e8a78b7";
+      url = "https://pkg.julialang.org/package/3cdcf5f2-1ef4-517c-9805-6587b60abb01/261dddd3b862bd2c940cf6ca4d1c8fe593e457c8";
+      name = "julia-bin-1.8.3-RecipesBase-1.3.3.tar.gz";
+      sha256 = "624293c5853edf636ac3d1a245b7090c643c75d2bdde0030beb16b56a9afb23a";
     };
+    juliaPath = "RecipesBase/z10lo";
     requiredJuliaPackages = [ SnoopPrecompile ];
   }
 
@@ -1008,6 +1051,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-JLLWrappers-1.4.1.tar.gz";
       sha256 = "3b996a0721dd8b36625f593284b8165204b7ff542a5625adb6329a6063eaaffc";
     };
+    juliaPath = "JLLWrappers/QpMQW";
     requiredJuliaPackages = [ Preferences ];
   }
 
@@ -1019,6 +1063,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXfixes_jll-5.0.3+4.tar.gz";
       sha256 = "995d3c65b26bd1cf8f659ddf873056f8cd5fff08799e1663597f12806dc9f61d";
     };
+    juliaPath = "Xorg_libXfixes_jll/1LNSm";
     requiredJuliaPackages = [ Xorg_libXfixes_jll-Xorg_libXfixes JLLWrappers Xorg_libX11_jll ];
   }
 
@@ -1042,6 +1087,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LAME_jll-3.100.1+0.tar.gz";
       sha256 = "15748e0e431f065215a9382e9c833ddd89433e136e061b3f2893711f9e8a1cb9";
     };
+    juliaPath = "LAME_jll/fcCkK";
     requiredJuliaPackages = [ LAME_jll-LAME JLLWrappers ];
   }
 
@@ -1065,7 +1111,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Grisu-1.0.2.tar.gz";
       sha256 = "f89b20c79f05bb792bad1367f49f2a1a9e945e2771c1b4ccec1d45a373534721";
     };
-
+    juliaPath = "Grisu/Z4Zfg";
   }
 
   {
@@ -1076,7 +1122,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-NaNMath-1.0.1.tar.gz";
       sha256 = "5e64af2fe84eb3261eb25d65fd8416017d4c10f3211bb5604e46b75aaeee534d";
     };
-
+    juliaPath = "NaNMath/MNJRI";
   }
 
   {
@@ -1087,6 +1133,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libiconv_jll-1.16.1+2.tar.gz";
       sha256 = "479d2ac36f0d7da03d06d307fb41f76ec572a6af6a62e1aaf79eba914eee37b9";
     };
+    juliaPath = "Libiconv_jll/ovuhc";
     requiredJuliaPackages = [ Libiconv_jll-Libiconv JLLWrappers ];
   }
 
@@ -1110,7 +1157,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Formatting-0.4.2.tar.gz";
       sha256 = "7749125b91525321cf6d279a642c503c88910fcfc6cb9db84a2ad2a3bc476ddf";
     };
-
+    juliaPath = "Formatting/BwWBf";
   }
 
   {
@@ -1121,6 +1168,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xcb_util_wm_jll-0.4.1+1.tar.gz";
       sha256 = "1dc8c63f48e411e999057f2337daab1c91be9f0678a21c51b5f1896207b64858";
     };
+    juliaPath = "Xorg_xcb_util_wm_jll/FIhie";
     requiredJuliaPackages = [ Xorg_xcb_util_wm_jll-Xorg_xcb_util_wm JLLWrappers Xorg_xcb_util_jll ];
   }
 
@@ -1138,12 +1186,13 @@ with juliaPkgs;
 
   {
     pname = "ColorVectorSpace";
-    version = "0.9.9";
+    version = "0.9.10";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/c3611d14-8923-5661-9e6a-0046d554d3a4/d08c20eef1f2cbc6e60fd3612ac4340b89fea322";
-      name = "julia-bin-1.8.3-ColorVectorSpace-0.9.9.tar.gz";
-      sha256 = "22b3e44891ea8784790bf1e0adfa940cd3a0cd920bcd0939e8de150c5a80c60c";
+      url = "https://pkg.julialang.org/package/c3611d14-8923-5661-9e6a-0046d554d3a4/600cc5508d66b78aae350f7accdb58763ac18589";
+      name = "julia-bin-1.8.3-ColorVectorSpace-0.9.10.tar.gz";
+      sha256 = "dd26667fe4e8325a86f13349cd233bbec5acc1f864fd78d8cebb39e814dcb0fc";
     };
+    juliaPath = "ColorVectorSpace/QI5vM";
     requiredJuliaPackages = [ ColorTypes TensorCore SpecialFunctions FixedPointNumbers ];
   }
 
@@ -1155,6 +1204,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xcb_util_image_jll-0.4.0+1.tar.gz";
       sha256 = "8f2abbe00d129022d7141cda5decc251e36ce6e0c0d6ed1b0691b69882e1790f";
     };
+    juliaPath = "Xorg_xcb_util_image_jll/gqRAg";
     requiredJuliaPackages = [ Xorg_xcb_util_image_jll-Xorg_xcb_util_image JLLWrappers Xorg_xcb_util_jll ];
   }
 
@@ -1178,7 +1228,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-URIs-1.4.1.tar.gz";
       sha256 = "a5ea619ff97280efc2a33f88b270fb202780a9d6b572c1750dbf6b2b468ced6e";
     };
-
+    juliaPath = "URIs/6ecRe";
   }
 
   {
@@ -1189,6 +1239,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-PlotUtils-1.3.2.tar.gz";
       sha256 = "1de91b31d8ddf0c447a8d97e1e3506025bc174d5e431e572d9b1d5709e3dd509";
     };
+    juliaPath = "PlotUtils/M092a";
     requiredJuliaPackages = [ ColorSchemes Colors Reexport SnoopPrecompile ];
   }
 
@@ -1200,7 +1251,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-IniFile-0.5.1.tar.gz";
       sha256 = "a8c803c937e24e653503263a1ee4e0c769dfe99d6e2a4ea7bb272101dd7c4d71";
     };
-
+    juliaPath = "IniFile/LzI2G";
   }
 
   {
@@ -1211,6 +1262,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LZO_jll-2.10.1+0.tar.gz";
       sha256 = "7ce0c595280044c5f216c05ee5385735e87d82860d045edbaef4c46cf0c113d0";
     };
+    juliaPath = "LZO_jll/CSp70";
     requiredJuliaPackages = [ LZO_jll-LZO JLLWrappers ];
   }
 
@@ -1234,6 +1286,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libffi_jll-3.2.2+1.tar.gz";
       sha256 = "e1edcee1f0f0cc66b058b29251ed6870fcaff4b8e06f77b19cfbf95a7cb90f5d";
     };
+    juliaPath = "Libffi_jll/ZTjhQ";
     requiredJuliaPackages = [ Libffi_jll-Libffi JLLWrappers ];
   }
 
@@ -1257,7 +1310,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-OrderedCollections-1.4.1.tar.gz";
       sha256 = "fd38807159096045defafbf0f8a3df6d9308245538748310e0379484ffb4fec5";
     };
-
+    juliaPath = "OrderedCollections/PRayh";
   }
 
   {
@@ -1268,18 +1321,19 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-RecipesPipeline-0.6.11.tar.gz";
       sha256 = "535b7688de972b2a06a9b06e72b68d6948bf5361e7db57fd3de4574d4d1225f3";
     };
+    juliaPath = "RecipesPipeline/XxUHt";
     requiredJuliaPackages = [ RecipesBase PlotUtils SnoopPrecompile NaNMath ];
   }
 
   {
     pname = "TranscodingStreams";
-    version = "0.9.10";
+    version = "0.9.11";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/3bb67fe8-82b1-5028-8e26-92a6c54297fa/e4bdc63f5c6d62e80eb1c0043fcc0360d5950ff7";
-      name = "julia-bin-1.8.3-TranscodingStreams-0.9.10.tar.gz";
-      sha256 = "e8ded46343fe99cb527ecc9374efa4054eab96526abf4995c20be3c87f05e017";
+      url = "https://pkg.julialang.org/package/3bb67fe8-82b1-5028-8e26-92a6c54297fa/94f38103c984f89cf77c402f2a68dbd870f8165f";
+      name = "julia-bin-1.8.3-TranscodingStreams-0.9.11.tar.gz";
+      sha256 = "c546a7fc5488f7457120227b6867b54b803baadda57f4d1ecd53c41e9d4a366e";
     };
-
+    juliaPath = "TranscodingStreams/MQucZ";
   }
 
   {
@@ -1290,6 +1344,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXrender_jll-0.9.10+4.tar.gz";
       sha256 = "411c96128b915b8c58feba46ed1a307d91f8ccdf219c9731a7dfe3d4d86d1d80";
     };
+    juliaPath = "Xorg_libXrender_jll/kA0MM";
     requiredJuliaPackages = [ Xorg_libXrender_jll-Xorg_libXrender JLLWrappers Xorg_libX11_jll ];
   }
 
@@ -1313,7 +1368,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LaTeXStrings-1.3.0.tar.gz";
       sha256 = "fad7e17a96d143b3c5f2185235356bfca34080bcf1e6e47879af4086f2fa7506";
     };
-
+    juliaPath = "LaTeXStrings/pJ7vn";
   }
 
   {
@@ -1324,6 +1379,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-fzf_jll-0.29.0+0.tar.gz";
       sha256 = "2505c51121106439b4b9760cd20365994a7e54cf465ba1024f288d2786d1a646";
     };
+    juliaPath = "fzf_jll/lUgCJ";
     requiredJuliaPackages = [ fzf_jll-fzf JLLWrappers ];
   }
 
@@ -1347,6 +1403,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-ChainRulesCore-1.15.6.tar.gz";
       sha256 = "842777bb9079bd32aaa615fcea423dec08b0490f14d76ccbd0466a6cb149c2d1";
     };
+    juliaPath = "ChainRulesCore/C73ay";
     requiredJuliaPackages = [ Compat ];
   }
 
@@ -1358,6 +1415,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-libvorbis_jll-1.3.7+1.tar.gz";
       sha256 = "f4341c63c01b75a86313601b0f89c00bf75a0312c1fd1fc5403f8aeb083c99fe";
     };
+    juliaPath = "libvorbis_jll/F1e3O";
     requiredJuliaPackages = [ libvorbis_jll-libvorbis JLLWrappers Ogg_jll ];
   }
 
@@ -1381,6 +1439,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Glib_jll-2.74.0+2.tar.gz";
       sha256 = "05db4b9e8affc909923f8c23e6d1f64d0309dc905ccc0edd69cadbebb2010d61";
     };
+    juliaPath = "Glib_jll/EIruA";
     requiredJuliaPackages = [ Glib_jll-Glib JLLWrappers Gettext_jll Libmount_jll Libiconv_jll Libffi_jll ];
   }
 
@@ -1404,6 +1463,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-FriBidi_jll-1.0.10+0.tar.gz";
       sha256 = "2acfbddebcecb973f601382c7122fa52bdc5354b232274aeab07794207374b01";
     };
+    juliaPath = "FriBidi_jll/6CC4V";
     requiredJuliaPackages = [ FriBidi_jll-FriBidi JLLWrappers ];
   }
 
@@ -1421,13 +1481,14 @@ with juliaPkgs;
 
   {
     pname = "SnoopPrecompile";
-    version = "1.0.1";
+    version = "1.0.3";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/66db9d55-30c0-4569-8b51-7e840670fc0c/f604441450a3c0569830946e5b33b78c928e1a85";
-      name = "julia-bin-1.8.3-SnoopPrecompile-1.0.1.tar.gz";
-      sha256 = "48e740b80cecfac909a46ed8ab6da680d4bc67d4e6c2b20348d129914a636fc4";
+      url = "https://pkg.julialang.org/package/66db9d55-30c0-4569-8b51-7e840670fc0c/e760a70afdcd461cf01a575947738d359234665c";
+      name = "julia-bin-1.8.3-SnoopPrecompile-1.0.3.tar.gz";
+      sha256 = "89369187149e11cfeba7a3fd368b45be467eba73b2f3d942615ac05a3efe836a";
     };
-
+    juliaPath = "SnoopPrecompile/1XXT1";
+    requiredJuliaPackages = [ Preferences ];
   }
 
   {
@@ -1438,6 +1499,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Ogg_jll-1.3.5+1.tar.gz";
       sha256 = "e28b938a5b6d7a27a6b66aeed2db9ebb1c225da9d50e7da1cb918f1ceeb185b3";
     };
+    juliaPath = "Ogg_jll/T4g4x";
     requiredJuliaPackages = [ Ogg_jll-Ogg JLLWrappers ];
   }
 
@@ -1461,6 +1523,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libglvnd_jll-1.6.0+0.tar.gz";
       sha256 = "1f11d2ce932667e7c150b0103e7e26f225d2f6ff2ad416166cf5a5894ee84d2f";
     };
+    juliaPath = "Libglvnd_jll/6lXn3";
     requiredJuliaPackages = [ Libglvnd_jll-Libglvnd JLLWrappers Xorg_libXext_jll Xorg_libX11_jll ];
   }
 
@@ -1484,6 +1547,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-OpenSSL-1.3.2.tar.gz";
       sha256 = "8fdd9f11c5c85a56605b1d71d536414717f00d50f7c1bdb8fed0c64bf82a26ee";
     };
+    juliaPath = "OpenSSL/kra0W";
     requiredJuliaPackages = [ OpenSSL_jll BitFlags ];
   }
 
@@ -1495,6 +1559,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libpthread_stubs_jll-0.1.0+3.tar.gz";
       sha256 = "f6532d1c6f74722677a1f89633e5844c22e6001bb2bdaa0eb2a9ccc49624feae";
     };
+    juliaPath = "Xorg_libpthread_stubs_jll/zqOOX";
     requiredJuliaPackages = [ Xorg_libpthread_stubs_jll-Xorg_libpthread_stubs JLLWrappers ];
   }
 
@@ -1512,12 +1577,13 @@ with juliaPkgs;
 
   {
     pname = "HTTP";
-    version = "1.6.2";
+    version = "1.6.3";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/cd3eb016-35fb-5094-929b-558a96fad6f3/2e13c9956c82f5ae8cbdb8335327e63badb8c4ff";
-      name = "julia-bin-1.8.3-HTTP-1.6.2.tar.gz";
-      sha256 = "960cbfe7c07ab5bdd80ea78b4d9481c188141995e910344e0614aaa46989c75e";
+      url = "https://pkg.julialang.org/package/cd3eb016-35fb-5094-929b-558a96fad6f3/fd9861adba6b9ae4b42582032d0936d456c8602d";
+      name = "julia-bin-1.8.3-HTTP-1.6.3.tar.gz";
+      sha256 = "f2ef7dd4804571e3975054cf6613f7fd4b4e2dab123e5038d79d1ed290445a68";
     };
+    juliaPath = "HTTP/kkBAx";
     requiredJuliaPackages = [ URIs IniFile LoggingExtras CodecZlib MbedTLS OpenSSL SimpleBufferStream ];
   }
 
@@ -1529,6 +1595,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXi_jll-1.7.10+4.tar.gz";
       sha256 = "2c77be5053d5f7ba608cb86bf63ddd27c143b8e64c174fcc9693c98b4028d806";
     };
+    juliaPath = "Xorg_libXi_jll/b3siQ";
     requiredJuliaPackages = [ Xorg_libXi_jll-Xorg_libXi JLLWrappers Xorg_libXext_jll Xorg_libXfixes_jll ];
   }
 
@@ -1552,6 +1619,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-XSLT_jll-1.1.34+0.tar.gz";
       sha256 = "379902d8943e36e8000ff7764065e50de52bb51da1255e79bed53bd9ff6b0bd8";
     };
+    juliaPath = "XSLT_jll/4AZBo";
     requiredJuliaPackages = [ XSLT_jll-XSLT JLLWrappers XML2_jll Libgpg_error_jll Libgcrypt_jll Libiconv_jll ];
   }
 
@@ -1575,7 +1643,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-UnicodeFun-0.4.1.tar.gz";
       sha256 = "716568e8870afd892d07acce887e40729b22074d8fc1622a7e21edfbf83c908c";
     };
-
+    juliaPath = "UnicodeFun/QjvWn";
   }
 
   {
@@ -1586,6 +1654,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Cairo_jll-1.16.1+1.tar.gz";
       sha256 = "395030b2e7d25b765a982ebba630a957c58f383051c505b6346481bf34f7ef12";
     };
+    juliaPath = "Cairo_jll/HW4xi";
     requiredJuliaPackages = [ Cairo_jll-Cairo Fontconfig_jll Xorg_libXrender_jll Pixman_jll FreeType2_jll JLLWrappers Bzip2_jll Glib_jll Xorg_libXext_jll libpng_jll LZO_jll ];
   }
 
@@ -1609,6 +1678,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_xcb_util_jll-0.4.0+1.tar.gz";
       sha256 = "93d9c4777c81dd5cc8f605d5afa5864283db47720d15861caf090c6e5a40a30e";
     };
+    juliaPath = "Xorg_xcb_util_jll/Ba3MF";
     requiredJuliaPackages = [ Xorg_xcb_util_jll-Xorg_xcb_util JLLWrappers Xorg_libxcb_jll ];
   }
 
@@ -1632,7 +1702,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Reexport-1.2.2.tar.gz";
       sha256 = "9d3a02aef4c4ba864d691e1ab0179423eac89e7007031187c79328441e2ab3fe";
     };
-
+    juliaPath = "Reexport/OxbHO";
   }
 
   {
@@ -1643,7 +1713,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-MbedTLS-1.1.7.tar.gz";
       sha256 = "5ddbd78e74f4186739b5c68cdd6c70ed49fc458f36ce830f11d65e827555634f";
     };
-
+    juliaPath = "MbedTLS/lqmet";
   }
 
   {
@@ -1654,6 +1724,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Fontconfig_jll-2.13.93+0.tar.gz";
       sha256 = "99e6f57e452a66eaca3d34a1db292d6df0bdb443f9afd6d40fb76a1b5fd894bf";
     };
+    juliaPath = "Fontconfig_jll/Y2Ubf";
     requiredJuliaPackages = [ Fontconfig_jll-Fontconfig JLLWrappers Bzip2_jll Libuuid_jll FreeType2_jll Expat_jll ];
   }
 
@@ -1677,6 +1748,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-GLFW_jll-3.3.8+0.tar.gz";
       sha256 = "b4fcd33cb82f3cec35f59c6c07bf0542d16d972512badbe0335fe3f9def8c32e";
     };
+    juliaPath = "GLFW_jll/Rctxo";
     requiredJuliaPackages = [ GLFW_jll-GLFW JLLWrappers Libglvnd_jll Xorg_libXcursor_jll Xorg_libXinerama_jll Xorg_libXrandr_jll Xorg_libXi_jll ];
   }
 
@@ -1700,6 +1772,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libgpg_error_jll-1.42.0+0.tar.gz";
       sha256 = "c10907db7f390438657d583f0aae6eb3bc0258c0e2d1cb6b67888f2b825cab80";
     };
+    juliaPath = "Libgpg_error_jll/jXazN";
     requiredJuliaPackages = [ Libgpg_error_jll-Libgpg_error JLLWrappers ];
   }
 
@@ -1723,6 +1796,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-DataStructures-0.18.13.tar.gz";
       sha256 = "ae06055da23802900a179277c44ff7f74c217059f4af39b19c97f2c6010aaf0d";
     };
+    juliaPath = "DataStructures/59MD0";
     requiredJuliaPackages = [ Compat OrderedCollections ];
   }
 
@@ -1734,6 +1808,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-x264_jll-2021.5.5+0.tar.gz";
       sha256 = "f5a92d0dbe23d95f88b16e569087868ba3e82e7656f3d422f8a98cd9ecde3b85";
     };
+    juliaPath = "x264_jll/ZcsnT";
     requiredJuliaPackages = [ x264_jll-x264 JLLWrappers ];
   }
 
@@ -1757,6 +1832,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-LogExpFunctions-0.3.19.tar.gz";
       sha256 = "72f5a01146b22a52d62594d04aa9b2254806ecd70b25667ab6b00f0873a37f2c";
     };
+    juliaPath = "LogExpFunctions/1QuJn";
     requiredJuliaPackages = [ IrrationalConstants ChainRulesCore ChangesOfVariables DocStringExtensions InverseFunctions ];
   }
 
@@ -1768,7 +1844,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Requires-1.3.0.tar.gz";
       sha256 = "0a2bdade81b8bf0dcded6e14390220c58746f3bcd01f46c805c04215e3f96a34";
     };
-
+    juliaPath = "Requires/Z8rfN";
   }
 
   {
@@ -1779,6 +1855,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Colors-0.12.10.tar.gz";
       sha256 = "c1277c4a478f796f73610c88270966bc7e57d6bc76f2fea37d34e6b9f2114a79";
     };
+    juliaPath = "Colors/mIuXl";
     requiredJuliaPackages = [ ColorTypes Reexport FixedPointNumbers ];
   }
 
@@ -1790,6 +1867,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libxkbfile_jll-1.1.0+4.tar.gz";
       sha256 = "76f66ab544c9e6bb060fc4e06b558f462411bfd5c9f44fb2bdee4d55d25a0d51";
     };
+    juliaPath = "Xorg_libxkbfile_jll/9Z72B";
     requiredJuliaPackages = [ Xorg_libxkbfile_jll-Xorg_libxkbfile JLLWrappers Xorg_libX11_jll ];
   }
 
@@ -1813,6 +1891,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXinerama_jll-1.1.4+4.tar.gz";
       sha256 = "ee93cdef2440588dc0730d6c4ae95537445cbf1a17c7d300e8f9d58bbad88ac0";
     };
+    juliaPath = "Xorg_libXinerama_jll/DWlLt";
     requiredJuliaPackages = [ Xorg_libXinerama_jll-Xorg_libXinerama JLLWrappers Xorg_libXext_jll ];
   }
 
@@ -1836,6 +1915,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-FreeType2_jll-2.10.4+0.tar.gz";
       sha256 = "9403236f31a1933a1c7cf37bc714a2ff8f69b5b144c8e68548771aed40c2c909";
     };
+    juliaPath = "FreeType2_jll/cBSNr";
     requiredJuliaPackages = [ FreeType2_jll-FreeType2 JLLWrappers Bzip2_jll ];
   }
 
@@ -1859,6 +1939,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libX11_jll-1.6.9+4.tar.gz";
       sha256 = "d20dfaeff568e736a9993743a45a12d09e11dc29989e4995e816536f794adfa9";
     };
+    juliaPath = "Xorg_libX11_jll/ICRWq";
     requiredJuliaPackages = [ Xorg_libX11_jll-Xorg_libX11 JLLWrappers Xorg_libxcb_jll Xorg_xtrans_jll ];
   }
 
@@ -1882,6 +1963,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-JLFzf-0.1.5.tar.gz";
       sha256 = "dc774b93cb932dfa8d1be8ea4a4cd7912f17aca916c6ac75c650a03387de79f4";
     };
+    juliaPath = "JLFzf/Zxmpv";
     requiredJuliaPackages = [ Pipe fzf_jll ];
   }
 
@@ -1893,6 +1975,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXdmcp_jll-1.1.3+4.tar.gz";
       sha256 = "1ab7cdb4794cbd9e56eb22f150dcc19284ffeb0b8404356ae43259ae902a502a";
     };
+    juliaPath = "Xorg_libXdmcp_jll/8KpPP";
     requiredJuliaPackages = [ Xorg_libXdmcp_jll-Xorg_libXdmcp JLLWrappers ];
   }
 
@@ -1916,7 +1999,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-MacroTools-0.5.10.tar.gz";
       sha256 = "1a4a49b4e4954a68e930227bd3b1a84f2f932bb9d91f3bf76bb236d17ffeead2";
     };
-
+    juliaPath = "MacroTools/qijNY";
   }
 
   {
@@ -1927,7 +2010,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-StatsAPI-1.5.0.tar.gz";
       sha256 = "8e77072da2cb1ac42d795a8bf71eb3e539024ea845aba6e4f9f39b1d9e1b4f75";
     };
-
+    juliaPath = "StatsAPI/y7Ydc";
   }
 
   {
@@ -1938,7 +2021,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Compat-4.5.0.tar.gz";
       sha256 = "630582931b884f8fd6a55e293ae530d8fe9be00107a88da2febef63e935ae07e";
     };
-
+    juliaPath = "Compat/HCarO";
   }
 
   {
@@ -1949,6 +2032,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-OpenSpecFun_jll-0.5.5+0.tar.gz";
       sha256 = "825dfeca597116dda8b49a6b97f9e3692eb18e72f2db10043d86b9df04446e29";
     };
+    juliaPath = "OpenSpecFun_jll/1Zaof";
     requiredJuliaPackages = [ OpenSpecFun_jll-OpenSpecFun JLLWrappers ];
   }
 
@@ -1972,6 +2056,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXau_jll-1.0.9+4.tar.gz";
       sha256 = "c63300ec31e85667a7e7cc80eb1ccbfa8253373154c739ee8351edad85941e51";
     };
+    juliaPath = "Xorg_libXau_jll/z2hT9";
     requiredJuliaPackages = [ Xorg_libXau_jll-Xorg_libXau JLLWrappers ];
   }
 
@@ -1995,6 +2080,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libXcursor_jll-1.2.0+4.tar.gz";
       sha256 = "e555ef1cd4b272cdb4a4365e0896f46b40b7ffb23ef1a9986184a790423aa9c3";
     };
+    juliaPath = "Xorg_libXcursor_jll/fjJH1";
     requiredJuliaPackages = [ Xorg_libXcursor_jll-Xorg_libXcursor JLLWrappers Xorg_libXfixes_jll Xorg_libXrender_jll ];
   }
 
@@ -2018,7 +2104,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Unzip-0.2.0.tar.gz";
       sha256 = "0a1af06b4b122aade8eba295cfa1b9a15e3ae174756809c51979c9cc5c6a6801";
     };
-
+    juliaPath = "Unzip/BU542";
   }
 
   {
@@ -2029,7 +2115,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-InverseFunctions-0.1.8.tar.gz";
       sha256 = "f0fae28ba4324b659ef14b699939038e83566300120f3b09fe80e4b0aa4792c4";
     };
-
+    juliaPath = "InverseFunctions/NUvSJ";
   }
 
   {
@@ -2040,6 +2126,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Libuuid_jll-2.36.0+0.tar.gz";
       sha256 = "15231151e1d742f34eee3e8b059f827dc17e4f0bc778a4e23cf0fd1ca505452d";
     };
+    juliaPath = "Libuuid_jll/1D2BD";
     requiredJuliaPackages = [ Libuuid_jll-Libuuid JLLWrappers ];
   }
 
@@ -2055,6 +2142,18 @@ with juliaPkgs;
     juliaPath = "2b77b304b0975d15bd5aeb4d1d5097ac6256ea3c";
   }
 
+  {
+    pname = "ArgParse";
+    version = "1.1.4";
+    src = fetchurl {
+      url = "https://pkg.julialang.org/package/c7e460c6-2fb9-53a9-8c5b-16f535851c63/3102bce13da501c9104df33549f511cd25264d7d";
+      name = "julia-bin-1.8.3-ArgParse-1.1.4.tar.gz";
+      sha256 = "49844c982b493f6751cfae5c23f72fd481ad9ae8da05d93ef4628e8e4dcc3213";
+    };
+    juliaPath = "ArgParse/bylyV";
+    requiredJuliaPackages = [ TextWrap ];
+  }
+
   {
     pname = "CodecZlib";
     version = "0.7.0";
@@ -2063,6 +2162,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-CodecZlib-0.7.0.tar.gz";
       sha256 = "6238792a7d5afa51092b3b2f44db5e63f93812f41defd3e63085018df40735ad";
     };
+    juliaPath = "CodecZlib/ruMLE";
     requiredJuliaPackages = [ TranscodingStreams ];
   }
 
@@ -2074,6 +2174,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-SortingAlgorithms-1.1.0.tar.gz";
       sha256 = "51c443bef2340c0b0fe9580b8b88a42f64c7878f6236eabe8a4fa73561cb6b18";
     };
+    juliaPath = "SortingAlgorithms/n1AWW";
     requiredJuliaPackages = [ DataStructures ];
   }
 
@@ -2085,6 +2186,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-StatsBase-0.33.21.tar.gz";
       sha256 = "a1f589f846b592e0248824be1ee01c685c12fd44da44bfe76009433339f7e3e5";
     };
+    juliaPath = "StatsBase/XgjIN";
     requiredJuliaPackages = [ LogExpFunctions SortingAlgorithms Missings DataStructures StatsAPI DataAPI ];
   }
 
@@ -2096,6 +2198,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Missings-1.1.0.tar.gz";
       sha256 = "11e5a721007c88a80e7e49b4a8ac62345498b4a284a9bd1599cf30e435caff94";
     };
+    juliaPath = "Missings/TpCXO";
     requiredJuliaPackages = [ DataAPI ];
   }
 
@@ -2107,6 +2210,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-Xorg_libxcb_jll-1.13.0+3.tar.gz";
       sha256 = "a17c907ca19050608ab2e22392f6628248dd4b4464f8fb7956b134429c8bdd65";
     };
+    juliaPath = "Xorg_libxcb_jll/nMYKH";
     requiredJuliaPackages = [ Xorg_libxcb_jll-Xorg_libxcb JLLWrappers XSLT_jll Xorg_libXau_jll Xorg_libpthread_stubs_jll Xorg_libXdmcp_jll ];
   }
 
@@ -2122,6 +2226,17 @@ with juliaPkgs;
     juliaPath = "5ba11d7fb2ceb4ca812844eb4af886a212b47f65";
   }
 
+  {
+    pname = "TextWrap";
+    version = "1.0.1";
+    src = fetchurl {
+      url = "https://pkg.julialang.org/package/b718987f-49a8-5099-9789-dcd902bef87d/9250ef9b01b66667380cf3275b3f7488d0e25faf";
+      name = "julia-bin-1.8.3-TextWrap-1.0.1.tar.gz";
+      sha256 = "6aadf30bb836806a57e3e4c356dcfff9d00ac3011a58e3a0944eaa0587f526a9";
+    };
+    juliaPath = "TextWrap/DsImh";
+  }
+
   {
     pname = "ChangesOfVariables";
     version = "0.1.4";
@@ -2130,32 +2245,10 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-ChangesOfVariables-0.1.4.tar.gz";
       sha256 = "9870d26baa5339b2082176bda264e056df510690a994b615051467fb2cb8f691";
     };
+    juliaPath = "ChangesOfVariables/afxDN";
     requiredJuliaPackages = [ ChainRulesCore ];
   }
 
-  {
-    pname = "libpng_jll";
-    version = "1.6.38+0";
-    src = fetchurl {
-      url = "https://pkg.julialang.org/package/b53b4c65-9356-5827-b1ea-8c7a1a84506f/94d180a6d2b5e55e447e2d27a29ed04fe79eb30c";
-      name = "julia-bin-1.8.3-libpng_jll-1.6.38+0.tar.gz";
-      sha256 = "211e93a0d57c7375ec6373161470f1e424a7283d0d1cad7cca387258a0482447";
-    };
-    requiredJuliaPackages = [ libpng_jll-libpng JLLWrappers ];
-  }
-
-  {
-    pname = "libpng_jll-libpng";
-    version = "1.6.38+0";
-    src = fetchurl {
-      url = "https://github.com/JuliaBinaryWrappers/libpng_jll.jl/releases/download/libpng-v1.6.38+0/libpng.v1.6.38.x86_64-linux-gnu.tar.gz";
-      name = "julia-bin-1.8.3-libpng_jll-libpng-1.6.38+0.tar.gz";
-      sha256 = "444268a49548a199d471769bd2d6438fd43b61597c2511249d34b300d19ecff2";
-    };
-    isJuliaArtifact = true;
-    juliaPath = "ddfc455343aff48d27c1b39d7fcb07e0d9242b50";
-  }
-
   {
     pname = "DocStringExtensions";
     version = "0.9.3";
@@ -2164,7 +2257,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-DocStringExtensions-0.9.3.tar.gz";
       sha256 = "10654268d0cf20c4d0ee4b8c991861407227d186e799858a55aa54a9a960d853";
     };
-
+    juliaPath = "DocStringExtensions/JVu77";
   }
 
   {
@@ -2175,6 +2268,7 @@ with juliaPkgs;
       name = "julia-bin-1.8.3-libaom_jll-3.4.0+0.tar.gz";
       sha256 = "e82f9e8486936c4964abff4a916c0ad651f2ff6bdf435d4e7350a570d156abcf";
     };
+    juliaPath = "libaom_jll/mb4Wf";
     requiredJuliaPackages = [ libaom_jll-libaom JLLWrappers ];
   }
 
@@ -2191,24 +2285,26 @@ with juliaPkgs;
   }
 
   {
-    pname = "TextWrap";
-    version = "1.0.1";
+    pname = "libpng_jll";
+    version = "1.6.38+0";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/b718987f-49a8-5099-9789-dcd902bef87d/9250ef9b01b66667380cf3275b3f7488d0e25faf";
-      name = "julia-bin-1.8.3-TextWrap-1.0.1.tar.gz";
-      sha256 = "6aadf30bb836806a57e3e4c356dcfff9d00ac3011a58e3a0944eaa0587f526a9";
+      url = "https://pkg.julialang.org/package/b53b4c65-9356-5827-b1ea-8c7a1a84506f/94d180a6d2b5e55e447e2d27a29ed04fe79eb30c";
+      name = "julia-bin-1.8.3-libpng_jll-1.6.38+0.tar.gz";
+      sha256 = "211e93a0d57c7375ec6373161470f1e424a7283d0d1cad7cca387258a0482447";
     };
+    juliaPath = "libpng_jll/9vklf";
+    requiredJuliaPackages = [ libpng_jll-libpng JLLWrappers ];
   }
 
   {
-    pname = "ArgParse";
-    version = "1.1.4";
+    pname = "libpng_jll-libpng";
+    version = "1.6.38+0";
     src = fetchurl {
-      url = "https://pkg.julialang.org/package/c7e460c6-2fb9-53a9-8c5b-16f535851c63/3102bce13da501c9104df33549f511cd25264d7d";
-      name = "julia-bin-1.8.3-ArgParse-1.1.4.tar.gz";
-      sha256 = "49844c982b493f6751cfae5c23f72fd481ad9ae8da05d93ef4628e8e4dcc3213";
+      url = "https://github.com/JuliaBinaryWrappers/libpng_jll.jl/releases/download/libpng-v1.6.38+0/libpng.v1.6.38.x86_64-linux-gnu.tar.gz";
+      name = "julia-bin-1.8.3-libpng_jll-libpng-1.6.38+0.tar.gz";
+      sha256 = "444268a49548a199d471769bd2d6438fd43b61597c2511249d34b300d19ecff2";
     };
-    requiredJuliaPackages = [ TextWrap ];
+    isJuliaArtifact = true;
+    juliaPath = "ddfc455343aff48d27c1b39d7fcb07e0d9242b50";
   }
-
 ]
diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
index b375a061b4f3..85826267f3d0 100644
--- a/pkgs/development/julia-modules/julia2nix.jl
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -63,7 +63,8 @@ function pkg_nix(name, version, uuid, tree_hash, deps)
                 url = "$(pkg_url(uuid, tree_hash))";
                 name = "$(julia_pname)-$(julia_version)-$(name)-$(version).tar.gz";
                 sha256 = "$(pkg_sha256(uuid, tree_hash))";
-            };$(if deps != "" "\n        " * deps else "" end)
+            };
+            juliaPath = "$(path)";$(if deps != "" "\n        " * deps else "" end)
         }
     """
     return nix
diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
index 6107c3aad9cb..68ec62c38e75 100644
--- a/pkgs/top-level/julia-packages.nix
+++ b/pkgs/top-level/julia-packages.nix
@@ -27,8 +27,8 @@ makeScope newScope (self:
                   ++ (foldr (p: a: a ++ (dependencies p.requiredJuliaPackages)) [] (filter hasJuliaPackage  packages')));
       in unique packages ++ (dependencies packages);
 
-    computeJuliaDepotPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/shared/julia") jpkgs;
-    computeJuliaLoadPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/share/julia/packages") jpkgs;
+    computeJuliaDepotPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/shared/julia/${p.packageCollection}") jpkgs;
+    computeJuliaLoadPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/share/julia/${p.packageCollection}/packages") jpkgs;
     computeJuliaArtifacts = jpkgs: lib.filter (p: p ? isJuliaArtifact && p.isJuliaArtifact == true) jpkgs;
 
     # The pname must correspond to the name 'PkgName' of the package
