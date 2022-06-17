From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Fri, 17 Jun 2022 18:26:07 +0000
Message-ID: <177819.rc900414644@nixpkgs.nixlore.dev>
In-Reply-To: <177819.rc900373335@nixpkgs.nixlore.dev>
References: <177819@nixpkgs.nixlore.dev> <177819.rc900373335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177819#discussion_r900414644
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -56,46 +112,96 @@ with lib; stdenv.mkDerivation rec {
> [...]
> 
>      mkdir -p $out/share/vcv-rack
> -    cp -r res Core.json template.vcv LICENSE* cacert.pem $out/share/vcv-rack
> +    cp -r res cacert.pem Core.json template.vcv LICENSE-GPLv3.txt $out/share/vcv-rack
> +    cp -r plugins/Fundamental/dist/Fundamental-*.vcvplugin $out/share/vcv-rack/Fundamental.vcvplugin
> 
>      # Override the default global resource file directory
>      wrapProgram $out/bin/Rack --add-flags "-s $out/share/vcv-rack"

I appreciate your honesty :). In general, one should not perform a wrap in an `installPhase`, but in the `fixupPhase`. Here's why: Here, because there's `wrapGAppsHook` in the `nativeBuildInputs`, what happens is that you wrap `Rack` in the `installPhase`, and then `wrapGAppsHook` wraps both the wrapped binary and the wrapper with the gapps environment variables. So I'd start testing with something like this:

```diff
diff --git i/pkgs/applications/audio/vcv-rack/default.nix w/pkgs/applications/audio/vcv-rack/default.nix
index e197bd8e39f..05ce2fb7290 100644
--- i/pkgs/applications/audio/vcv-rack/default.nix
+++ w/pkgs/applications/audio/vcv-rack/default.nix
@@ -28,7 +28,8 @@
 , speex
 , stdenv
 , wrapGAppsHook
-, zstd }:
+, zstd
+}:
 
 let
   # The package repo vendors some of the package dependencies as submodules.
@@ -178,9 +179,6 @@ stdenv.mkDerivation rec {
     cp -r res cacert.pem Core.json template.vcv LICENSE-GPLv3.txt $out/share/vcv-rack
     cp -r plugins/Fundamental/dist/Fundamental-*.vcvplugin $out/share/vcv-rack/Fundamental.vcvplugin
 
-    # Override the default global resource file directory
-    wrapProgram $out/bin/Rack --add-flags "-s $out/share/vcv-rack"
-
     # Extract pngs from the Apple icon image and create
     # the missing ones from the 1024x1024 image.
     icns2png --extract icon.icns
@@ -195,6 +193,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  preFixup = ''
+    # Override the default global resource file directory
+    makeWrapperArgs=('--add-flags -s $out/share/vcv-rack')
+  '';
+
   meta = with lib; {
     description = "Open-source virtual modular synthesizer";
     homepage = "https://vcvrack.com/";
```

Applied on top of the current changes.
