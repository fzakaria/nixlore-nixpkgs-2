From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] classicube: add .desktop file
Date: Sat, 24 Dec 2022 11:26:41 +0000
Message-ID: <207282.rc1056800305@nixpkgs.nixlore.dev>
In-Reply-To: <207282.patch.cb7ce15ad123@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev> <207282.patch.cb7ce15ad123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282#discussion_r1056800305
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -75,6 +76,21 @@ stdenv.mkDerivation rec {
> [...]
> +    [Desktop Entry]
> +    Type = Application
> +    Exec = "$out/bin/ClassiCube"
> +    Icon = "$out/share/resources/CCicon.png"
> +    Name = ClassiCube
> +    GenericName = Sandbox Block Game
> +    Categories = ["Game"]
> +    EOF

Instead of writing the desktop file manually, you could use `makeDesktopItem` and `copyDesktopItems` instead (I dont know where to find them in the docs, so ... [source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-desktopitem/default.nix) and [example](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/applications/graphics/ipe/default.nix))

I used the following patch and installed it via home-manager and tested on kde
```patch
--- orig.nix	2022-12-24 07:11:16.692263376 -0400
+++ default.nix	2022-12-24 07:05:38.361080499 -0400
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , dos2unix
 , makeWrapper
+, makeDesktopItem
+, copyDesktopItems
 , SDL2
 , libGL
 , curl
@@ -21,7 +23,19 @@
     sha256 = "sha256-m7pg9OL2RuCVKgFD3hMtIeY0XdJ1YviXBFVJH8/T5gI=";
   };
 
-  nativeBuildInputs = [ dos2unix makeWrapper ];
+  nativeBuildInputs = [ dos2unix makeWrapper copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = pname;
+      genericName = "Sandbox Block Game";
+      exec = "ClassiCube";
+      icon = "CCicon";
+      comment = "Minecraft Classic inspired sandbox game";
+      categories = [ "Game" ];
+    })
+  ];
 
   prePatch = ''
     # The ClassiCube sources have DOS-style newlines
@@ -64,8 +78,14 @@
   postBuild = "cd -";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/bin"
     cp 'src/ClassiCube' "$out/bin"
+
+    mkdir -p "$out/share/icons/hicolor/256x256/apps"
+    cp misc/CCicon.png "$out/share/icons/hicolor/256x256/apps"
+
     # ClassiCube puts downloaded resources
     # next to the location of the executable by default.
     # This doesn't work with Nix
@@ -75,6 +95,8 @@
     wrapProgram "$out/bin/ClassiCube" \
       --run 'mkdir -p "$HOME/.local/share/ClassiCube"' \
       --run 'cd       "$HOME/.local/share/ClassiCube"'
+
+    runHook postInstall
   '';
 
   meta = with lib; {

```
