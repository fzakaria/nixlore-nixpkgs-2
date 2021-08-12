From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: fix missing player error
Date: Thu, 12 Aug 2021 02:28:19 +0000
Message-ID: <133568.c897298819@nixpkgs.nixlore.dev>
In-Reply-To: <133568@nixpkgs.nixlore.dev>
References: <133568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133568#issuecomment-897298819
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Error: error: The default player (VLC) does not seem to be installed`

could you apply this patch?

```patch
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 580408d36d3..666e3f66f6e 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -24,11 +24,12 @@
 , nspr
 , xorg
 , streamlink
+, vlc
 }:
 let
   basename = "streamlink-twitch-gui";
   runtimeLibs = lib.makeLibraryPath [ libudev0-shim ];
-  runtimeBins = lib.makeBinPath [ streamlink ];
+  runtimeBins = lib.makeBinPath [ streamlink vlc ];
   arch =
     if stdenv.hostPlatform.system == "x86_64-linux"
     then
@@ -96,11 +97,16 @@ stdenv.mkDerivation rec {
     # Install all files, remove unnecessary ones
     cp -a . $out/opt/${basename}/
     rm -r $out/opt/${basename}/{{add,remove}-menuitem.sh,credits.html,icons/}
-
-    wrapProgram $out/opt/${basename}/${basename} --add-flags "--no-version-check" --prefix LD_LIBRARY_PATH : ${runtimeLibs} --prefix PATH : ${runtimeBins}
-
     ln -s "$out/opt/${basename}/${basename}" $out/bin/
-    ln -s "${desktopItem}/share/applications" $out/share/
+    cp -r "${desktopItem}/share/applications" $out/share/
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "--no-version-check" \
+      --prefix LD_LIBRARY_PATH : ${runtimeLibs} \
+      --prefix PATH : ${runtimeBins}
+    )
   '';
 
   desktopItem = makeDesktopItem {
```

if someone could submit a pr upstream to add `/run/current-system/sw/bin` to here https://github.com/streamlink/streamlink-twitch-gui/blob/9be126dc135f891809f6033944ef955ad2bcd4c8/src/config/players.json#L19
then we wouldn't need to add it to path ( i think )
