From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 22:49:23 +0000
Message-ID: <136101.c908757397@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-908757397
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest version of the patch (make sure to check the contents!)

Patch
```diff

From 0efd9b48dbc985dddd557b27ca10f7cf195acd94 Mon Sep 17 00:00:00 2001
From: Zack A <boppy@nwcpz.com>
Date: Mon, 30 Aug 2021 08:29:12 -0700
Subject: [PATCH] oni2: commons & packages approach

---
 pkgs/applications/editors/oni2/common.nix     | 295 ++++++++++++++++++
 pkgs/applications/editors/oni2/default.nix    | 273 ----------------
 .../editors/oni2/esy_skia_use_nixpkgs.patch   |   6 +-
 pkgs/applications/editors/oni2/packages.nix   |  20 ++
 pkgs/top-level/all-packages.nix               |   4 +-
 5 files changed, 321 insertions(+), 277 deletions(-)
 create mode 100644 pkgs/applications/editors/oni2/common.nix
 delete mode 100644 pkgs/applications/editors/oni2/default.nix
 create mode 100644 pkgs/applications/editors/oni2/packages.nix

diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
new file mode 100644
index 00000000000..ffaeabd0d54
--- /dev/null
+++ b/pkgs/applications/editors/oni2/common.nix
@@ -0,0 +1,295 @@
+{ variant, version, rev, sha256, fetchDepsSha256, license }:
+
+{ lib
+, stdenv
+, nodePackages
+  # Fetch dependencies
+, fetchFromGitHub
+, gitMinimal
+, curlMinimal
+, cacert
+, yarn
+, unzip
+, xorg
+, nodejs
+, ripgrep
+, fontconfig
+, libGL
+, libGLU
+, ncurses
+, acl
+, harfbuzz
+, libjpeg
+, expat
+, icu58
+, libpng
+  # Build
+, jq
+, perl
+, makeWrapper
+, bash
+, which
+, nasm
+, python
+, gn
+, ninja
+, cmake
+, clang
+, fixup_yarn_lock
+, callPackage
+}:
+let
+  source = fetchFromGitHub {
+    repo = variant;
+    owner = "onivim";
+    inherit rev sha256;
+  };
+
+  fetchDeps = stdenv.mkDerivation {
+    name = "oni2-fetch-deps";
+
+    patches = [
+      # Patch esy_skia builder to use nixpkgs ninja, gn tools and icu, expat and libpng libraries.
+      ./esy_skia_use_nixpkgs.patch
+    ];
+
+    unpackPhase = ''
+      cp ${source}/release.json ./
+      cp ${source}/package.json ./
+      cp -r ${source}/release.esy.lock ./
+      cp -r ${source}/node ./
+      cp -r ${source}/extensions ./
+      chmod -R +w node
+      chmod -R +w extensions
+    '';
+
+    nativeBuildInputs = [
+      jq
+      nodePackages.esy
+      gitMinimal
+      curlMinimal
+      cacert
+      python
+      perl
+      unzip
+      yarn
+    ];
+
+    buildPhase = ''
+      export ESY__PREFIX=$NIX_BUILD_TOP/esy
+      export ESY__GLOBAL_PATH=PATH
+
+      esy '@release' install
+
+      ln -s $NIX_BUILD_TOP/esy/source/i/ $NIX_BUILD_TOP/source
+
+      cd $NIX_BUILD_TOP/source
+      cd $(ls | grep "^esy_skia")
+ 
+      # Prefetch esy_skia pinned dependencies
+      # angle2, dng_sdk, piex and sfntly are unique and need to be fetched
+      # zlib and webp used here seem to be outdated, so it's impossible to link esy_skia against upstream zlib and webp
+      cat DEPS | grep -E '{|}|angle2|dng_sdk|piex|sfntly|zlib|webp' > DEPS-upd
+      mv DEPS{-upd,}
+      python tools/git-sync-deps
+ 
+      # Patch esy_skia builder to use nixpkgs ninja, gn tools and icu, expat and libpng libraries.
+      #cd esy
+      #patch build.sh ${./esy_skia_use_nixpkgs.patch}
+ 
+      cd $NIX_BUILD_TOP/source
+      cd $(ls | grep '^revery' | grep -v '__s__')
+      jq '.esy.build |= "bash -c \"\(.)\""' package.json > package-upd.json
+      mv package{-upd,}.json
+
+      # Delete esy_cmake and ninja dependencies (they are brought from Nixpkgs)
+      # Removing them from release.esy.lock is hard because it reports corruption
+      for d in "revery__s__esy_cmake" "ninja"
+      do
+          cd $NIX_BUILD_TOP/source
+          cd $(ls | grep $d)
+          rm -rf *
+      done
+ 
+      rm -rf $(find $NIX_BUILD_TOP/esy -name .git)
+    '';
+
+    installPhase = ''
+      mkdir $out
+      cp -r $NIX_BUILD_TOP/esy $out/
+    '';
+
+    dontPatchShebangs = true;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = fetchDepsSha256;
+  };
+in
+stdenv.mkDerivation (rec {
+  pname = "oni2";
+  inherit version;
+
+  nativeBuildInputs = [
+    clang
+    makeWrapper
+    nodePackages.esy
+    bash
+    perl
+    which
+    nasm
+    python
+    gn
+    ninja
+    cmake
+    jq
+    yarn
+    fixup_yarn_lock
+  ];
+
+  buildInputs = [
+    nodejs
+    ripgrep
+    fontconfig
+    libGL
+    libGLU
+    ncurses
+    acl
+    harfbuzz
+    libjpeg
+    expat
+    icu58
+    libpng
+  ] ++ (with xorg; [
+    libX11
+    libXext
+    libXi
+    libXxf86vm
+    libXrandr
+    libXinerama
+    libXcursor
+    libICE
+    libSM
+    libXt
+    libxkbfile
+  ]);
+
+  unpackPhase = ''
+    cp -r ${source}/* ./
+    cp -r ${fetchDeps}/esy ./
+
+    chmod -R +w esy
+    chmod +w assets/configuration
+    chmod -R a+w node/
+    chmod -R a+w extensions/
+  '';
+
+  hardeningDisable = [ "fortify" ];
+
+  node = (callPackage ./node.nix { }).offline_cache;
+  extensions = (callPackage ./extensions.nix { }).offline_cache;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # Esy by default erases the entire environment, so the builder makes a wrapper over bash to automatically re-export it
+    mkdir wrapped-bash
+    set BASH $(which bash)
+    echo "#!$BASH" > wrapped-bash/bash
+    export | sed 's/PATH="/PATH="$PATH:/' >> wrapped-bash/bash
+    echo "exec $BASH \"\$@\"" >> wrapped-bash/bash
+    chmod +x wrapped-bash/bash
+
+    # Use custom builder for Oni2 to provide necessary environment to it
+    echo 'declare -x NIX_LDFLAGS="$NIX_LDFLAGS -lXext -lharfbuzz -ljpeg -lpthread -lpng -lexpat"' > build.sh
+    echo $(jq -r '.esy.build' package.json) >> build.sh
+    jq '.esy.build |= "bash build.sh"' package.json > package-upd.json
+    mv package{-upd,}.json
+
+    export PATH="$NIX_BUILD_TOP/wrapped-bash:$PATH"
+    patchShebangs $NIX_BUILD_TOP/esy/source
+
+    echo "" > assets/configuration/setup.json # it will be set at installation phase.
+
+    substituteInPlace src/gen_buildinfo/generator.re --replace "git rev-parse --short HEAD" "echo '${version}'"
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Required by yarn
+    export HOME=$NIX_BUILD_TOP/
+
+    # Install pinned yarn packages
+    yarnInstall() {
+      # Remove `resolutions` section from package.json
+      jq 'del(.resolutions)' $3/package.json > $3/package-upd.json
+      cp $3/package{-upd,}.json
+
+      # Copy custom yarn.lock to match updated package.json, do fixup
+      cp $2 $3/yarn.lock
+      fixup_yarn_lock $3/yarn.lock
+
+    # Make yarn install prefetched dependencies
+     yarn config --offline set yarn-offline-mirror $1
+     # Set explicit node install directory for node-gyp.
+     npm_config_nodedir=${nodejs} yarn install --frozen-lockfile --offline --no-progress --non-interactive --cwd $3
+    }
+    yarnInstall ${node} ${./node.lock} node
+    yarnInstall ${extensions} ${./extensions.lock} extensions
+
+    export ESY__PREFIX="$NIX_BUILD_TOP/esy"
+    esy '@release' install # should do nothing
+
+    export ESY__GLOBAL_PATH=PATH
+    # Create link to bin directory, currently empty
+    esy '@release' sh -c "ln -s \$cur__bin result"
+    # Finish building Oni2
+    esy '@release' x Oni2 --help
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+
+    cp -Lr ./result $out/bin
+    cp -r ./node $out/
+    cp -r ./extensions $out/
+
+    chmod +w $out/bin
+    chmod +x $out/bin/Oni2 $out/bin/Oni2_editor
+    # Unset LANG. See https://github.com/onivim/oni2/issues/3772
+    mv $out/bin/Oni2{,_unwrapped}
+    makeWrapper $out/bin/Oni2{_unwrapped,} --unset LANG
+    mv $out/bin/Oni2_editor{,_unwrapped}
+    makeWrapper $out/bin/Oni2_editor{_unwrapped,} --unset LANG
+
+    rm -f $out/bin/setup.json
+    jq -n "{node: \"${nodejs}/bin/node\", nodeScript: \"$out/node\", bundledExtensions: \"$out/extensions\", rg: \"${ripgrep}/bin/rg\"}" > $out/bin/setup.json
+
+    mkdir -p $out/share/applications $out/share/pixmaps
+    cp ${source}/scripts/linux/Onivim2.desktop $out/share/applications
+    cp ${source}/assets/images/icon512.png $out/share/pixmaps/Onivim2.png
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Native, lightweight modal code editor";
+    longDescription = ''
+      Onivim 2 is a reimagination of the Oni editor. Onivim 2 aims to bring the speed of Sublime, the language integration of VSCode, and the modal editing experience of Vim together, in a single package.
+    '';
+    homepage = "https://v2.onivim.io/";
+    inherit license;
+    maintainers = with maintainers; [ gardspirito ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+})
+
diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
deleted file mode 100644
index af80b11cc0d..00000000000
--- a/pkgs/applications/editors/oni2/default.nix
+++ /dev/null
@@ -1,273 +0,0 @@
-{ lib, stdenv
-, nodePackages
-# Fetch dependencies
-, fetchFromGitHub, gitMinimal, curlMinimal, cacert, yarn, unzip
-, xorg, nodejs, ripgrep, fontconfig, libGL, libGLU, ncurses, acl, harfbuzz, libjpeg, expat, icu58, libpng
-# Build
-, jq, perl, makeWrapper, bash, which, nasm, python, gn, ninja, cmake, clang, fixup_yarn_lock, callPackage
-}:
-
-let
-  mkOni2 = { variant, version, rev, sha256, fetchDepsSha256, license }:
-    let
-      source = fetchFromGitHub {
-        repo = variant;
-        owner = "onivim";
-        inherit rev sha256;
-      };
-
-      fetchDeps = stdenv.mkDerivation {
-        name = "oni2-fetch-deps";
-
-        unpackPhase = ''
-          cp ${source}/release.json ./
-          cp ${source}/package.json ./
-          cp -r ${source}/release.esy.lock ./
-          cp -r ${source}/node ./
-          cp -r ${source}/extensions ./
-          chmod -R +w node
-          chmod -R +w extensions
-        '';
-
-        nativeBuildInputs = [
-          jq
-          nodePackages.esy
-          gitMinimal
-          curlMinimal
-          cacert
-          python
-          perl
-          unzip
-          yarn
-        ];
-
-        buildPhase = ''
-          export ESY__PREFIX=$NIX_BUILD_TOP/esy
-          export ESY__GLOBAL_PATH=PATH
-
-          esy '@release' install
-
-          ln -s $NIX_BUILD_TOP/esy/source/i/ $NIX_BUILD_TOP/source
-
-          cd $NIX_BUILD_TOP/source
-          cd $(ls | grep "^esy_skia")
-
-          # Prefetch esy_skia pinned dependencies
-          # angle2, dng_sdk, piex and sfntly are unique and need to be fetched
-          # zlib and webp used here seem to be outdated, so it's impossible to link esy_skia against upstream zlib and webp
-          cat DEPS | grep -E '{|}|angle2|dng_sdk|piex|sfntly|zlib|webp' > DEPS-upd
-          mv DEPS{-upd,}
-          python tools/git-sync-deps
-
-          # Patch esy_skia builder to use nixpkgs ninja, gn tools and icu, expat and libpng libraries.
-          cd esy
-          patch build.sh ${./esy_skia_use_nixpkgs.patch}
-
-          cd $NIX_BUILD_TOP/source
-          cd $(ls | grep '^revery' | grep -v '__s__')
-          jq '.esy.build |= "bash -c \"\(.)\""' package.json > package-upd.json
-          mv package{-upd,}.json
-
-          # Delete esy_cmake and ninja dependencies (they are brought from Nixpkgs)
-          # Removing them from release.esy.lock is hard because it reports corruption
-          for d in "revery__s__esy_cmake" "ninja"
-          do
-              cd $NIX_BUILD_TOP/source
-              cd $(ls | grep $d)
-              rm -rf *
-          done
-
-          rm -rf $(find $NIX_BUILD_TOP/esy -name .git)
-        '';
-
-        installPhase = ''
-          mkdir $out
-          cp -r $NIX_BUILD_TOP/esy $out/
-        '';
-
-        dontPatchShebangs = true;
-
-        impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-
-        outputHashMode = "recursive";
-        outputHashAlgo = "sha256";
-        outputHash = fetchDepsSha256;
-      };
-    in stdenv.mkDerivation rec {
-      pname = "oni2";
-      inherit version;
-
-      nativeBuildInputs = [
-        clang
-        makeWrapper
-        nodePackages.esy
-        bash
-        perl
-        which
-        nasm
-        python
-        gn
-        ninja
-        cmake
-        jq
-        yarn
-        fixup_yarn_lock
-      ];
-
-      buildInputs = [
-        nodejs
-        ripgrep
-        fontconfig
-        libGL
-        libGLU
-        ncurses
-        acl
-        harfbuzz
-        libjpeg
-        expat
-        icu58
-        libpng
-      ] ++ (with xorg; [
-        libX11
-        libXext
-        libXi
-        libXxf86vm
-        libXrandr
-        libXinerama
-        libXcursor
-        libICE
-        libSM
-        libXt
-        libxkbfile
-      ]);
-
-      unpackPhase = ''
-        cp -r ${source}/* ./
-        cp -r ${fetchDeps}/esy ./
-
-        chmod -R +w esy
-        chmod +w assets/configuration
-        chmod -R a+w node/
-        chmod -R a+w extensions/
-      '';
-
-      hardeningDisable = [ "fortify" ];
-
-      node = (callPackage ./node.nix { }).offline_cache;
-      extensions = (callPackage ./extensions.nix { }).offline_cache;
-
-      configurePhase = ''
-        runHook preConfigure
-
-        # Esy by default erases the entire environment, so the builder makes a wrapper over bash to automatically re-export it
-        mkdir wrapped-bash
-        set BASH $(which bash)
-        echo "#!$BASH" > wrapped-bash/bash
-        export | sed 's/PATH="/PATH="$PATH:/' >> wrapped-bash/bash
-        echo "exec $BASH \"\$@\"" >> wrapped-bash/bash
-        chmod +x wrapped-bash/bash
-
-        # Use custom builder for Oni2 to provide necessary environment to it
-        echo 'declare -x NIX_LDFLAGS="$NIX_LDFLAGS -lXext -lharfbuzz -ljpeg -lpthread -lpng -lexpat"' > build.sh
-        echo $(jq -r '.esy.build' package.json) >> build.sh
-        jq '.esy.build |= "bash build.sh"' package.json > package-upd.json
-        mv package{-upd,}.json
-
-        export PATH="$NIX_BUILD_TOP/wrapped-bash:$PATH"
-        patchShebangs $NIX_BUILD_TOP/esy/source
-
-        echo "" > assets/configuration/setup.json # it will be set at installation phase.
-
-        substituteInPlace src/gen_buildinfo/generator.re --replace "git rev-parse --short HEAD" "echo '${version}'"
-
-        runHook postConfigure
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-
-        # Required by yarn
-        export HOME=$NIX_BUILD_TOP/
-
-        # Install pinned yarn packages
-        yarnInstall() {
-          # Remove `resolutions` section from package.json
-          jq 'del(.resolutions)' $3/package.json > $3/package-upd.json
-          cp $3/package{-upd,}.json
-
-          # Copy custom yarn.lock to match updated package.json, do fixup
-          cp $2 $3/yarn.lock
-          fixup_yarn_lock $3/yarn.lock
-
-          # Make yarn install prefetched dependencies
-          yarn config --offline set yarn-offline-mirror $1
-          # Set explicit node install directory for node-gyp.
-          npm_config_nodedir=${nodejs} yarn install --frozen-lockfile --offline --no-progress --non-interactive --cwd $3
-        }
-        yarnInstall ${node} ${./node.lock} node
-        yarnInstall ${extensions} ${./extensions.lock} extensions
-
-        export ESY__PREFIX="$NIX_BUILD_TOP/esy"
-        esy '@release' install # should do nothing
-
-        export ESY__GLOBAL_PATH=PATH
-        # Create link to bin directory, currently empty
-        esy '@release' sh -c "ln -s \$cur__bin result"
-        # Finish building Oni2
-        esy '@release' x Oni2 --help
-
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir $out
-
-        cp -Lr ./result $out/bin
-        cp -r ./node $out/
-        cp -r ./extensions $out/
-
-        chmod +w $out/bin
-        chmod +x $out/bin/Oni2 $out/bin/Oni2_editor
-        # Unset LANG. See https://github.com/onivim/oni2/issues/3772
-        mv $out/bin/Oni2{,_unwrapped}
-        makeWrapper $out/bin/Oni2{_unwrapped,} --unset LANG
-        mv $out/bin/Oni2_editor{,_unwrapped}
-        makeWrapper $out/bin/Oni2_editor{_unwrapped,} --unset LANG
-
-        rm -f $out/bin/setup.json
-        jq -n "{node: \"${nodejs}/bin/node\", nodeScript: \"$out/node\", bundledExtensions: \"$out/extensions\", rg: \"${ripgrep}/bin/rg\"}" > $out/bin/setup.json
-
-        mkdir -p $out/share/applications $out/share/pixmaps
-        cp ${source}/scripts/linux/Onivim2.desktop $out/share/applications
-        cp ${source}/assets/images/icon512.png $out/share/pixmaps/Onivim2.png
-
-        runHook postInstall
-      '';
-
-      meta = with lib; {
-        description = "Native, lightweight modal code editor";
-        longDescription = ''
-          Onivim 2 is a reimagination of the Oni editor. Onivim 2 aims to bring the speed of Sublime, the language integration of VSCode, and the modal editing experience of Vim together, in a single package.
-        '';
-        homepage = "https://v2.onivim.io/";
-        inherit license;
-        maintainers = with maintainers; [ gardspirito ];
-        platforms =
-          [ "x86_64-linux" "x86_64-darwin" ];
-      };
-    };
-in mkOni2 {
-  variant = "oni2";
-  license = {
-    fullName = "Outrun Labs End User License Agreement";
-    url =
-      "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
-    free = false;
-  };
-  version = "0.5.7";
-  rev = "v0.5.7";
-  sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
-  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";
-}
diff --git a/pkgs/applications/editors/oni2/esy_skia_use_nixpkgs.patch b/pkgs/applications/editors/oni2/esy_skia_use_nixpkgs.patch
index 50a1802816c..49f49c34d6e 100644
--- a/pkgs/applications/editors/oni2/esy_skia_use_nixpkgs.patch
+++ b/pkgs/applications/editors/oni2/esy_skia_use_nixpkgs.patch
@@ -1,7 +1,7 @@
-diff --git a/build-or.sh b/build.sh
+diff --git a/esy/build-or.sh b/esy/build.sh
 index be0bc6f..fddc9cb 100644
---- a/build-or.sh
-+++ b/build.sh
+--- a/esy/build-or.sh
++++ b/esy/build.sh
 @@ -50,6 +50,6 @@ else
          echo "llvm toolset-7.0 does not need to be manually activated"
      fi
diff --git a/pkgs/applications/editors/oni2/packages.nix b/pkgs/applications/editors/oni2/packages.nix
new file mode 100644
index 00000000000..f1f149af9b5
--- /dev/null
+++ b/pkgs/applications/editors/oni2/packages.nix
@@ -0,0 +1,20 @@
+{ callPackage }:
+
+let
+  mkOni2 = opts: callPackage (import ./common.nix opts);
+in
+{
+  oni2 = mkOni2 {
+    variant = "oni2";
+    license = {
+      fullName = "Outrun Labs End User License Agreement";
+      url =
+        "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
+        free = false;
+    };
+    version = "0.5.7";
+    rev = "v0.5.7";
+    sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
+    fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";
+  } {};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab9739b64cc..ea8c765deb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3199,7 +3199,9 @@ with pkgs;
 
   optar = callPackage ../tools/graphics/optar {};
 
-  oni2 = callPackage ../applications/editors/oni2 { };
+  oni2Packages = recurseIntoAttrs (callPackage ../applications/editors/oni2/packages.nix { });
+
+  oni2 = oni2Packages.oni2;
 
   obinskit = callPackage ../applications/misc/obinskit {};
 
-- 
2.32.0
```
