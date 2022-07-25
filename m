From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable udevSupport in SDL
Date: Mon, 25 Jul 2022 16:12:50 +0000
Message-ID: <182558.c1194301236@nixpkgs.nixlore.dev>
In-Reply-To: <182558@nixpkgs.nixlore.dev>
References: <182558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182558#issuecomment-1194301236
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give an example for a controller that doesn’t work currently, but does with `udevSupport = true`?
I tried all modes supported by my 8BitDo Pro 2 and all worked except the Nintendo Switch mode, which also doesn’t work when SDL is compiled with `udevSupport = true` (I tested this with `sdl-jstest`).

If you apply the following patch to nixpkgs, building yuzu should only rebuild SDL and yuzu, but no other dependencies:

```patch
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index f1ef9259031..a92c4ccb472 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     qttools
     qtwebengine
     rapidjson
-    SDL2
+    (SDL2.override { udevSupport = true; })
     sndio
     speexdsp
     udev
```
