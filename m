From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `obs-studio` Browser Source - Hardware Acceleration not Enabled
Date: Mon, 17 Apr 2023 21:01:16 +0000
Message-ID: <226468.c1512079448@nixpkgs.nixlore.dev>
In-Reply-To: <226468@nixpkgs.nixlore.dev>
References: <226468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226468#issuecomment-1512079448
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get hardware acceleration working with the following patch along with launching obs as `./result/bin/obs --verbose --enable-gpu --use-gl=egl`

```diff
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 2ac85084b41..faad5c7b0c1 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -42,6 +42,7 @@
 , srt
 , qtwayland
 , wrapQtAppsHook
+, libGL
 }:
 
 let
@@ -133,7 +134,7 @@ stdenv.mkDerivation rec {
   dontWrapGApps = true;
   preFixup = ''
     qtWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libX11 libvlc ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libX11 libvlc libGL ]}"
       ''${gappsWrapperArgs[@]}
     )
   '';
```

![swappy-20230417_170028](https://user-images.githubusercontent.com/25372613/232609767-7d8a5865-fde0-4bfc-b9c6-83f36339d40e.png)
