From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] teams: adds darwin
Date: Thu, 27 Jan 2022 14:00:39 +0000
Message-ID: <157006.patch.63851a1637a4@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/63851a1637a42ad5b5d7076ac91174dd264544b8
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teams/default.nix      | 226 ++++++++++--------
 1 file changed, 132 insertions(+), 94 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 52935267cf2e..9a2fd8ed9608 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -14,109 +14,147 @@
 , xdg-utils
 , systemd
 , nodePackages
+, xar
+, cpio
 , enableRectOverlay ? false }:
 
-stdenv.mkDerivation rec {
+let 
   pname = "teams";
   version = "1.4.00.26453";
-
-  src = fetchurl {
-    url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
-    sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
+  meta = with lib; {
+    description = "Microsoft Teams";
+    homepage = "https://teams.microsoft.com";
+    downloadPage = "https://teams.microsoft.com/downloads";
+    license = licenses.unfree;
+    maintainers = [ maintainers.liff ];
+    platforms = platforms.linux ++ platforms.darwin;
   };
+  
+  linux = stdenv.mkDerivation rec {
+      inherit pname version meta;
 
-  nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook nodePackages.asar ];
-
-  unpackCmd = "dpkg -x $curSrc .";
-
-  buildInputs = atomEnv.packages ++ [
-    libuuid
-    at-spi2-atk
-  ];
-
-  runtimeDependencies = [
-    (lib.getLib systemd)
-    pulseaudio
-    libappindicator-gtk3
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin")
-    gappsWrapperArgs+=(--add-flags --disable-namespace-sandbox)
-    gappsWrapperArgs+=(--add-flags --disable-setuid-sandbox)
-  '';
-
-
-  buildPhase = ''
-    runHook preBuild
-
-    asar extract share/teams/resources/app.asar "$TMP/work"
-    substituteInPlace $TMP/work/main.bundle.js \
-        --replace "/usr/share/pixmaps/" "$out/share/pixmaps" \
-        --replace "/usr/bin/xdg-mime" "${xdg-utils}/bin/xdg-mime" \
-        --replace "Exec=/usr/bin/" "Exec=" # Remove usage of absolute path in autostart.
-    asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" share/teams/resources/app.asar
-
-    runHook postBuild
-  '';
-
-  preferLocalBuild = true;
+      src = fetchurl {
+        url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
+        sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
+      };
 
-  installPhase = ''
-    runHook preInstall
+      nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook nodePackages.asar ];
 
-    mkdir -p $out/{opt,bin}
+      unpackCmd = "dpkg -x $curSrc .";
 
-    mv share/teams $out/opt/
-    mv share $out/share
+      buildInputs = atomEnv.packages ++ [
+        libuuid
+        at-spi2-atk
+      ];
 
-    substituteInPlace $out/share/applications/teams.desktop \
-      --replace /usr/bin/ ""
+      runtimeDependencies = [
+        (lib.getLib systemd)
+        pulseaudio
+        libappindicator-gtk3
+      ];
 
-    ln -s $out/opt/teams/teams $out/bin/
+      preFixup = ''
+        gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin")
+        gappsWrapperArgs+=(--add-flags --disable-namespace-sandbox)
+        gappsWrapperArgs+=(--add-flags --disable-setuid-sandbox)
+      '';
+
+
+      buildPhase = ''
+        runHook preBuild
+
+        asar extract share/teams/resources/app.asar "$TMP/work"
+        substituteInPlace $TMP/work/main.bundle.js \
+            --replace "/usr/share/pixmaps/" "$out/share/pixmaps" \
+            --replace "/usr/bin/xdg-mime" "${xdg-utils}/bin/xdg-mime" \
+            --replace "Exec=/usr/bin/" "Exec=" # Remove usage of absolute path in autostart.
+        asar pack --unpack='{*.node,*.ftz,rect-overlay}' "$TMP/work" share/teams/resources/app.asar
+
+        runHook postBuild
+      '';
+
+      preferLocalBuild = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/{opt,bin}
+
+        mv share/teams $out/opt/
+        mv share $out/share
+
+        substituteInPlace $out/share/applications/teams.desktop \
+          --replace /usr/bin/ ""
+
+        ln -s $out/opt/teams/teams $out/bin/
+
+        ${lib.optionalString (!enableRectOverlay) ''
+        # Work-around screen sharing bug
+        # https://docs.microsoft.com/en-us/answers/questions/42095/sharing-screen-not-working-anymore-bug.html
+        rm $out/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/rect-overlay
+        ''}
+
+        runHook postInstall
+      '';
+
+      dontAutoPatchelf = true;
+
+      # Includes runtimeDependencies in the RPATH of the included Node modules
+      # so that dynamic loading works. We cannot use directly runtimeDependencies
+      # here, since the libraries from runtimeDependencies are not propagated
+      # to the dynamically loadable node modules because of a condition in
+      # autoPatchElfHook since *.node modules have Type: DYN (Shared object file)
+      # instead of EXEC or INTERP it expects.
+      # Fixes: https://github.com/NixOS/nixpkgs/issues/85449
+      postFixup = ''
+        autoPatchelf "$out"
+
+        runtime_rpath="${lib.makeLibraryPath runtimeDependencies}"
+
+        for mod in $(find "$out/opt/teams" -name '*.node'); do
+          mod_rpath="$(patchelf --print-rpath "$mod")"
+
+          echo "Adding runtime dependencies to RPATH of Node module $mod"
+          patchelf --set-rpath "$runtime_rpath:$mod_rpath" "$mod"
+        done;
+
+        # fix for https://docs.microsoft.com/en-us/answers/questions/298724/open-teams-meeting-link-on-linux-doens39t-work.html?childToView=309406#comment-309406
+        # while we create the wrapper ourselves, gappsWrapperArgs leads to the same issue
+        # another option would be to introduce gappsWrapperAppendedArgs, to allow control of positioning
+        substituteInPlace "$out/bin/teams" --replace '.teams-wrapped"  --disable-namespace-sandbox --disable-setuid-sandbox "$@"' '.teams-wrapped" "$@" --disable-namespace-sandbox --disable-setuid-sandbox'
+      '';
+    };
+
+    appName = "Teams.app";
+
+    darwin = stdenv.mkDerivation {
+      inherit pname version meta;
+
+      src = fetchurl {
+        url = "https://statics.teams.cdn.office.net/production-osx/${version}/Teams_osx.pkg";
+        sha256 = "TlQEYNvIkQ7drkS2SInTe26iYRdf3u3kptRcgQMEVqk=";
+      };
+
+      buildInputs = [ xar cpio ];
 
-    ${lib.optionalString (!enableRectOverlay) ''
-    # Work-around screen sharing bug
-    # https://docs.microsoft.com/en-us/answers/questions/42095/sharing-screen-not-working-anymore-bug.html
-    rm $out/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/rect-overlay
-    ''}
-
-    runHook postInstall
-  '';
-
-  dontAutoPatchelf = true;
-
-  # Includes runtimeDependencies in the RPATH of the included Node modules
-  # so that dynamic loading works. We cannot use directly runtimeDependencies
-  # here, since the libraries from runtimeDependencies are not propagated
-  # to the dynamically loadable node modules because of a condition in
-  # autoPatchElfHook since *.node modules have Type: DYN (Shared object file)
-  # instead of EXEC or INTERP it expects.
-  # Fixes: https://github.com/NixOS/nixpkgs/issues/85449
-  postFixup = ''
-    autoPatchelf "$out"
-
-    runtime_rpath="${lib.makeLibraryPath runtimeDependencies}"
-
-    for mod in $(find "$out/opt/teams" -name '*.node'); do
-      mod_rpath="$(patchelf --print-rpath "$mod")"
-
-      echo "Adding runtime dependencies to RPATH of Node module $mod"
-      patchelf --set-rpath "$runtime_rpath:$mod_rpath" "$mod"
-    done;
-
-    # fix for https://docs.microsoft.com/en-us/answers/questions/298724/open-teams-meeting-link-on-linux-doens39t-work.html?childToView=309406#comment-309406
-    # while we create the wrapper ourselves, gappsWrapperArgs leads to the same issue
-    # another option would be to introduce gappsWrapperAppendedArgs, to allow control of positioning
-    substituteInPlace "$out/bin/teams" --replace '.teams-wrapped"  --disable-namespace-sandbox --disable-setuid-sandbox "$@"' '.teams-wrapped" "$@" --disable-namespace-sandbox --disable-setuid-sandbox'
-  '';
-
-  meta = with lib; {
-    description = "Microsoft Teams";
-    homepage = "https://teams.microsoft.com";
-    downloadPage = "https://teams.microsoft.com/downloads";
-    license = licenses.unfree;
-    maintainers = [ maintainers.liff ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
+      unpackPhase = ''
+        xar -xf $src
+        zcat < Teams_osx_app.pkg/Payload | cpio -i
+      '';
+
+      sourceRoot = "Microsoft\ Teams.app";
+      dontPatch = true;
+      dontConfigure = true;
+      dontBuild = true;
+
+      installPhase = ''
+        runHook preInstallPhase
+        mkdir -p $out/{Applications/${appName},bin}
+        cp -R . $out/Applications/${appName}
+        ln -s $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
+        runHook postInstallPhase
+      '';
+    };
+in if stdenv.isDarwin
+   then darwin
+   else linux
