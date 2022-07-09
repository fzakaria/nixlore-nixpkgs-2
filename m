From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Sat, 09 Jul 2022 23:59:45 +0000
Message-ID: <180387.c1179623565@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#issuecomment-1179623565
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maybe you can somehow incorporate `makeBinaryWrapper` or `makeWrapper` into this, instead of rolling your own? not sure if there's a good way to do that thinking
> 
> That is what I tried first, but I have not found a way to call these at runtime.

Would something like this work?
```diff
--- a/pkgs/applications/audio/faust/faust2alqt.nix
+++ b/pkgs/applications/audio/faust/faust2alqt.nix
@@ -2,7 +2,7 @@
 , alsa-lib
 , qtbase
 , writeText
-, runtimeShell
+, makeBinaryWrapper
 }:
 
 faust.wrapWithBuildEnv rec {
@@ -18,15 +18,10 @@ faust.wrapWithBuildEnv rec {
 
   # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
   wrapBinary = writeText "wrapBinary" ''
+    source ${makeBinaryWrapper}/nix-support/hook
+
     for p in $FILES; do
-      binary=$(basename --suffix=.dsp "$p")
-      touch "$binary"-temp-wrap.sh
-      echo '#!${runtimeShell}' >> "$binary"-temp-wrap.sh
-      echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
-      echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
-      mv "$binary" ."$binary"-wrapped
-      mv "$binary"-temp-wrap.sh "$binary"
-      chmod +x "$binary"
+      makeWrapper --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
     done
   '';
 
```

> Do you have any idea how I could get `faust2lv2` working with `qt5`?

No idea. I don't really know how to test any of these scripts, tbh.
