From: "Jade" <jade@witchof.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xivlauncher: 1.0.4 -> 1.0.5
Date: Tue, 03 Oct 2023 09:15:41 +0000
Message-ID: <258767.patch.c227ca80b170@nixpkgs.nixlore.dev>
In-Reply-To: <258767@nixpkgs.nixlore.dev>
References: <258767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258767/commits/c227ca80b1700a02b13ee07cc3149415fef60df5
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xivlauncher/default.nix | 147 ++++++++++++++++-------------
 pkgs/games/xivlauncher/deps.nix    |   3 +
 2 files changed, 85 insertions(+), 65 deletions(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index f98771ec0fbf..90237e3a6d6e 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -1,80 +1,97 @@
-{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
-, copyDesktopItems, makeDesktopItem, makeWrapper
-, useSteamRun ? true }:
+{ lib
+, buildDotnetModule
+, fetchFromGitHub
+, dotnetCorePackages
+, SDL2
+, libsecret
+, glib
+, gnutls
+, aria2
+, steam
+, gst_all_1
+, copyDesktopItems
+, makeDesktopItem
+, makeWrapper
+, useSteamRun ? true
+}:
 
 let
-  rev = "1.0.4";
+  rev = "1.0.5";
 in
-  buildDotnetModule rec {
-    pname = "XIVLauncher";
-    version = rev;
+buildDotnetModule rec {
+  pname = "XIVLauncher";
+  version = rev;
 
-    src = fetchFromGitHub {
-      owner = "goatcorp";
-      repo = "XIVLauncher.Core";
-      inherit rev;
-      hash = "sha256-HbOo1aCBYnLXI2QZEBSRQNchHD2/fo50M2ZnIXkRn6Y=";
-      fetchSubmodules = true;
-    };
+  src = fetchFromGitHub {
+    owner = "goatcorp";
+    repo = "XIVLauncher.Core";
+    inherit rev;
+    hash = "sha256-nGCaVALgx3wNLgy77dxc7Am3zZjmi10kqSEhZi/WFyA=";
+    fetchSubmodules = true;
+  };
 
-    nativeBuildInputs = [ copyDesktopItems makeWrapper ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
 
-    buildInputs = with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ];
+  buildInputs = with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ];
 
-    projectFile = "src/XIVLauncher.Core/XIVLauncher.Core.csproj";
-    nugetDeps = ./deps.nix; # File generated with `nix-build -A xivlauncher.passthru.fetch-deps`
+  projectFile = "src/XIVLauncher.Core/XIVLauncher.Core.csproj";
+  nugetDeps = ./deps.nix; # File generated with `nix-build -A xivlauncher.passthru.fetch-deps`
 
-    dotnetFlags = [
-      "-p:BuildHash=${rev}"
-      "-p:PublishSingleFile=false"
-    ];
+  dotnetFlags = [
+    "-p:BuildHash=${rev}"
+    "-p:PublishSingleFile=false"
+  ];
 
-    postPatch = ''
-      substituteInPlace lib/FFXIVQuickLauncher/src/XIVLauncher.Common/Game/Patch/Acquisition/Aria/AriaHttpPatchAcquisition.cs \
-        --replace 'ariaPath = "aria2c"' 'ariaPath = "${aria2}/bin/aria2c"'
-    '';
+  postPatch = ''
+    substituteInPlace lib/FFXIVQuickLauncher/src/XIVLauncher.Common/Game/Patch/Acquisition/Aria/AriaHttpPatchAcquisition.cs \
+      --replace 'ariaPath = "aria2c"' 'ariaPath = "${aria2}/bin/aria2c"'
+  '';
 
-    postInstall = ''
-      mkdir -p $out/share/pixmaps
-      cp src/XIVLauncher.Core/Resources/logo.png $out/share/pixmaps/xivlauncher.png
-    '';
+  postInstall = ''
+    mkdir -p $out/share/pixmaps
+    cp src/XIVLauncher.Core/Resources/logo.png $out/share/pixmaps/xivlauncher.png
+  '';
 
-    postFixup = lib.optionalString useSteamRun (let
-      steam-run = (steam.override {
-        extraPkgs = pkgs: [ pkgs.libunwind ];
-      }).run;
-    in ''
-      substituteInPlace $out/bin/XIVLauncher.Core \
-        --replace 'exec' 'exec ${steam-run}/bin/steam-run'
-    '') + ''
-      wrapProgram $out/bin/XIVLauncher.Core --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
-      # the reference to aria2 gets mangled as UTF-16LE and isn't detectable by nix: https://github.com/NixOS/nixpkgs/issues/220065
-      mkdir -p $out/nix-support
-      echo ${aria2} >> $out/nix-support/depends
-    '';
+  postFixup = lib.optionalString useSteamRun
+    (
+      let
+        steam-run = (steam.override {
+          extraPkgs = pkgs: [ pkgs.libunwind ];
+        }).run;
+      in
+      ''
+        substituteInPlace $out/bin/XIVLauncher.Core \
+          --replace 'exec' 'exec ${steam-run}/bin/steam-run'
+      ''
+    ) + ''
+    wrapProgram $out/bin/XIVLauncher.Core --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
+    # the reference to aria2 gets mangled as UTF-16LE and isn't detectable by nix: https://github.com/NixOS/nixpkgs/issues/220065
+    mkdir -p $out/nix-support
+    echo ${aria2} >> $out/nix-support/depends
+  '';
 
-    executables = [ "XIVLauncher.Core" ];
+  executables = [ "XIVLauncher.Core" ];
 
-    runtimeDeps = [ SDL2 libsecret glib gnutls ];
+  runtimeDeps = [ SDL2 libsecret glib gnutls ];
 
-    desktopItems = [
-      (makeDesktopItem {
-        name = "xivlauncher";
-        exec = "XIVLauncher.Core";
-        icon = "xivlauncher";
-        desktopName = "XIVLauncher";
-        comment = meta.description;
-        categories = [ "Game" ];
-        startupWMClass = "XIVLauncher.Core";
-      })
-    ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "xivlauncher";
+      exec = "XIVLauncher.Core";
+      icon = "xivlauncher";
+      desktopName = "XIVLauncher";
+      comment = meta.description;
+      categories = [ "Game" ];
+      startupWMClass = "XIVLauncher.Core";
+    })
+  ];
 
-    meta = with lib; {
-      description = "Custom launcher for FFXIV";
-      homepage = "https://github.com/goatcorp/FFXIVQuickLauncher";
-      license = licenses.gpl3;
-      maintainers = with maintainers; [ sersorrel witchof0x20 ];
-      platforms = [ "x86_64-linux" ];
-      mainProgram = "XIVLauncher.Core";
-    };
-  }
+  meta = with lib; {
+    description = "Custom launcher for FFXIV";
+    homepage = "https://github.com/goatcorp/FFXIVQuickLauncher";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sersorrel witchof0x20 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "XIVLauncher.Core";
+  };
+}
diff --git a/pkgs/games/xivlauncher/deps.nix b/pkgs/games/xivlauncher/deps.nix
index b92db7c2dec5..10b646fc8c41 100644
--- a/pkgs/games/xivlauncher/deps.nix
+++ b/pkgs/games/xivlauncher/deps.nix
@@ -33,6 +33,8 @@
   (fetchNuGet { pname = "NETStandard.Library"; version = "1.6.1"; sha256 = "1z70wvsx2d847a2cjfii7b83pjfs34q05gb037fdjikv5kbagml8"; })
   (fetchNuGet { pname = "NETStandard.Library"; version = "2.0.3"; sha256 = "1fn9fxppfcg4jgypp2pmrpr6awl3qz1xmnri0cygpkwvyx27df1y"; })
   (fetchNuGet { pname = "Newtonsoft.Json"; version = "12.0.2"; sha256 = "0w2fbji1smd2y7x25qqibf1qrznmv4s6s0jvrbvr6alb7mfyqvh5"; })
+  (fetchNuGet { pname = "PInvoke.Kernel32"; version = "0.7.124"; sha256 = "0n1245s2p5735n8xgmahrx7g8mw32pxdn4rr9dydb9r6mvgm9bhk"; })
+  (fetchNuGet { pname = "PInvoke.Windows.Core"; version = "0.7.124"; sha256 = "16qkn91gh3aiab2330q5j1vlx2ni4m4kkz04dvsqlm8lr7ldizlz"; })
   (fetchNuGet { pname = "runtime.any.System.Collections"; version = "4.3.0"; sha256 = "0bv5qgm6vr47ynxqbnkc7i797fdi8gbjjxii173syrx14nmrkwg0"; })
   (fetchNuGet { pname = "runtime.any.System.Diagnostics.Tools"; version = "4.3.0"; sha256 = "1wl76vk12zhdh66vmagni66h5xbhgqq7zkdpgw21jhxhvlbcl8pk"; })
   (fetchNuGet { pname = "runtime.any.System.Diagnostics.Tracing"; version = "4.3.0"; sha256 = "00j6nv2xgmd3bi347k00m7wr542wjlig53rmj28pmw7ddcn97jbn"; })
@@ -75,6 +77,7 @@
   (fetchNuGet { pname = "runtime.unix.System.Private.Uri"; version = "4.3.0"; sha256 = "1jx02q6kiwlvfksq1q9qr17fj78y5v6mwsszav4qcz9z25d5g6vk"; })
   (fetchNuGet { pname = "runtime.unix.System.Runtime.Extensions"; version = "4.3.0"; sha256 = "0pnxxmm8whx38dp6yvwgmh22smknxmqs5n513fc7m4wxvs1bvi4p"; })
   (fetchNuGet { pname = "Serilog"; version = "2.12.0"; sha256 = "0lqxpc96qcjkv9pr1rln7mi4y7n7jdi4vb36c2fv3845w1vswgr4"; })
+  (fetchNuGet { pname = "Serilog.Enrichers.Sensitive"; version = "1.7.2"; sha256 = "1f3r4jrfiz47vnvy7m0w6d8280nhhna67xwbagx1i557m9qvjssg"; })
   (fetchNuGet { pname = "Serilog.Enrichers.Thread"; version = "3.1.0"; sha256 = "1y75aiv2k1sxnh012ixkx92fq1yl8srqggy8l439igg4p223hcqi"; })
   (fetchNuGet { pname = "Serilog.Sinks.Async"; version = "1.5.0"; sha256 = "0bcb3n6lmg5wfj806mziybfmbb8gyiszrivs3swf0msy8w505gyg"; })
   (fetchNuGet { pname = "Serilog.Sinks.Console"; version = "3.1.1"; sha256 = "0j99as641y1k6havwwkhyr0n08vibiblmfjj6nz051mz8g3864fn"; })
