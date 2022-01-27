From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] teams: cleanup with nixpkgs-fmt
Date: Thu, 27 Jan 2022 14:00:41 +0000
Message-ID: <157006.patch.08989f69de7e@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/08989f69de7eb755f08db6597d1656d9cf7442c2
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teams/default.nix      | 206 +++++++++---------
 1 file changed, 104 insertions(+), 102 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 79add7b6e1c1..bb3956d0339f 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -17,9 +17,10 @@
 , xar
 , cpio
 , makeWrapper
-, enableRectOverlay ? false }:
+, enableRectOverlay ? false
+}:
 
-let 
+let
   pname = "teams";
   version = "1.4.00.26453";
   meta = with lib; {
@@ -30,132 +31,133 @@ let
     maintainers = [ maintainers.liff ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-  
-  linux = stdenv.mkDerivation rec {
-      inherit pname version meta;
-
-      src = fetchurl {
-        url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
-        sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
-      };
-
-      nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook nodePackages.asar ];
 
-      unpackCmd = "dpkg -x $curSrc .";
-
-      buildInputs = atomEnv.packages ++ [
-        libuuid
-        at-spi2-atk
-      ];
+  linux = stdenv.mkDerivation rec {
+    inherit pname version meta;
 
-      runtimeDependencies = [
-        (lib.getLib systemd)
-        pulseaudio
-        libappindicator-gtk3
-      ];
+    src = fetchurl {
+      url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
+      sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
+    };
 
-      preFixup = ''
-        gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin")
-        gappsWrapperArgs+=(--add-flags --disable-namespace-sandbox)
-        gappsWrapperArgs+=(--add-flags --disable-setuid-sandbox)
-      '';
+    nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook nodePackages.asar ];
 
+    unpackCmd = "dpkg -x $curSrc .";
 
-      buildPhase = ''
-        runHook preBuild
+    buildInputs = atomEnv.packages ++ [
+      libuuid
+      at-spi2-atk
+    ];
 
-        asar extract share/teams/resources/app.asar "$TMP/work"
-        substituteInPlace $TMP/work/main.bundle.js \
-            --replace "/usr/share/pixmaps/" "$out/share/pixmaps" \
-            --replace "/usr/bin/xdg-mime" "${xdg-utils}/bin/xdg-mime" \
-            --replace "Exec=/usr/bin/" "Exec=" # Remove usage of absolute path in autostart.
-        asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" share/teams/resources/app.asar
+    runtimeDependencies = [
+      (lib.getLib systemd)
+      pulseaudio
+      libappindicator-gtk3
+    ];
 
-        runHook postBuild
-      '';
+    preFixup = ''
+      gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin")
+      gappsWrapperArgs+=(--add-flags --disable-namespace-sandbox)
+      gappsWrapperArgs+=(--add-flags --disable-setuid-sandbox)
+    '';
 
-      preferLocalBuild = true;
 
-      installPhase = ''
-        runHook preInstall
+    buildPhase = ''
+      runHook preBuild
 
-        mkdir -p $out/{opt,bin}
+      asar extract share/teams/resources/app.asar "$TMP/work"
+      substituteInPlace $TMP/work/main.bundle.js \
+          --replace "/usr/share/pixmaps/" "$out/share/pixmaps" \
+          --replace "/usr/bin/xdg-mime" "${xdg-utils}/bin/xdg-mime" \
+          --replace "Exec=/usr/bin/" "Exec=" # Remove usage of absolute path in autostart.
+      asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" share/teams/resources/app.asar
 
-        mv share/teams $out/opt/
-        mv share $out/share
+      runHook postBuild
+    '';
 
-        substituteInPlace $out/share/applications/teams.desktop \
-          --replace /usr/bin/ ""
+    preferLocalBuild = true;
 
-        ln -s $out/opt/teams/teams $out/bin/
+    installPhase = ''
+      runHook preInstall
 
-        ${lib.optionalString (!enableRectOverlay) ''
-        # Work-around screen sharing bug
-        # https://docs.microsoft.com/en-us/answers/questions/42095/sharing-screen-not-working-anymore-bug.html
-        rm $out/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/rect-overlay
-        ''}
+      mkdir -p $out/{opt,bin}
 
-        runHook postInstall
-      '';
+      mv share/teams $out/opt/
+      mv share $out/share
 
-      dontAutoPatchelf = true;
+      substituteInPlace $out/share/applications/teams.desktop \
+        --replace /usr/bin/ ""
 
-      # Includes runtimeDependencies in the RPATH of the included Node modules
-      # so that dynamic loading works. We cannot use directly runtimeDependencies
-      # here, since the libraries from runtimeDependencies are not propagated
-      # to the dynamically loadable node modules because of a condition in
-      # autoPatchElfHook since *.node modules have Type: DYN (Shared object file)
-      # instead of EXEC or INTERP it expects.
-      # Fixes: https://github.com/NixOS/nixpkgs/issues/85449
-      postFixup = ''
-        autoPatchelf "$out"
+      ln -s $out/opt/teams/teams $out/bin/
 
-        runtime_rpath="${lib.makeLibraryPath runtimeDependencies}"
+      ${lib.optionalString (!enableRectOverlay) ''
+      # Work-around screen sharing bug
+      # https://docs.microsoft.com/en-us/answers/questions/42095/sharing-screen-not-working-anymore-bug.html
+      rm $out/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/rect-overlay
+      ''}
 
-        for mod in $(find "$out/opt/teams" -name '*.node'); do
-          mod_rpath="$(patchelf --print-rpath "$mod")"
+      runHook postInstall
+    '';
 
-          echo "Adding runtime dependencies to RPATH of Node module $mod"
-          patchelf --set-rpath "$runtime_rpath:$mod_rpath" "$mod"
-        done;
+    dontAutoPatchelf = true;
 
-        # fix for https://docs.microsoft.com/en-us/answers/questions/298724/open-teams-meeting-link-on-linux-doens39t-work.html?childToView=309406#comment-309406
-        # while we create the wrapper ourselves, gappsWrapperArgs leads to the same issue
-        # another option would be to introduce gappsWrapperAppendedArgs, to allow control of positioning
-        substituteInPlace "$out/bin/teams" --replace '.teams-wrapped"  --disable-namespace-sandbox --disable-setuid-sandbox "$@"' '.teams-wrapped" "$@" --disable-namespace-sandbox --disable-setuid-sandbox'
-      '';
-    };
+    # Includes runtimeDependencies in the RPATH of the included Node modules
+    # so that dynamic loading works. We cannot use directly runtimeDependencies
+    # here, since the libraries from runtimeDependencies are not propagated
+    # to the dynamically loadable node modules because of a condition in
+    # autoPatchElfHook since *.node modules have Type: DYN (Shared object file)
+    # instead of EXEC or INTERP it expects.
+    # Fixes: https://github.com/NixOS/nixpkgs/issues/85449
+    postFixup = ''
+      autoPatchelf "$out"
 
-    appName = "Teams.app";
+      runtime_rpath="${lib.makeLibraryPath runtimeDependencies}"
 
-    darwin = stdenv.mkDerivation {
-      inherit pname version meta;
+      for mod in $(find "$out/opt/teams" -name '*.node'); do
+        mod_rpath="$(patchelf --print-rpath "$mod")"
 
-      src = fetchurl {
-        url = "https://statics.teams.cdn.office.net/production-osx/${version}/Teams_osx.pkg";
-        sha256 = "1mg6a3b3954w4xy5rlcrwxczymygl61dv2rxqp45sjcsh3hp39q0";
-      };
+        echo "Adding runtime dependencies to RPATH of Node module $mod"
+        patchelf --set-rpath "$runtime_rpath:$mod_rpath" "$mod"
+      done;
 
-      buildInputs = [ xar cpio makeWrapper ];
+      # fix for https://docs.microsoft.com/en-us/answers/questions/298724/open-teams-meeting-link-on-linux-doens39t-work.html?childToView=309406#comment-309406
+      # while we create the wrapper ourselves, gappsWrapperArgs leads to the same issue
+      # another option would be to introduce gappsWrapperAppendedArgs, to allow control of positioning
+      substituteInPlace "$out/bin/teams" --replace '.teams-wrapped"  --disable-namespace-sandbox --disable-setuid-sandbox "$@"' '.teams-wrapped" "$@" --disable-namespace-sandbox --disable-setuid-sandbox'
+    '';
+  };
 
-      unpackPhase = ''
-        xar -xf $src
-        zcat < Teams_osx_app.pkg/Payload | cpio -i
-      '';
+  appName = "Teams.app";
 
-      sourceRoot = "Microsoft\ Teams.app";
-      dontPatch = true;
-      dontConfigure = true;
-      dontBuild = true;
+  darwin = stdenv.mkDerivation {
+    inherit pname version meta;
 
-      installPhase = ''
-        runHook preInstallPhase
-        mkdir -p $out/{Applications/${appName},bin}
-        cp -R . $out/Applications/${appName}
-        makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
-        runHook postInstallPhase
-      '';
+    src = fetchurl {
+      url = "https://statics.teams.cdn.office.net/production-osx/${version}/Teams_osx.pkg";
+      sha256 = "1mg6a3b3954w4xy5rlcrwxczymygl61dv2rxqp45sjcsh3hp39q0";
     };
-in if stdenv.isDarwin
-   then darwin
-   else linux
+
+    buildInputs = [ xar cpio makeWrapper ];
+
+    unpackPhase = ''
+      xar -xf $src
+      zcat < Teams_osx_app.pkg/Payload | cpio -i
+    '';
+
+    sourceRoot = "Microsoft\ Teams.app";
+    dontPatch = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstallPhase
+      mkdir -p $out/{Applications/${appName},bin}
+      cp -R . $out/Applications/${appName}
+      makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
+      runHook postInstallPhase
+    '';
+  };
+in
+if stdenv.isDarwin
+then darwin
+else linux
