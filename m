From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 20210910 -> 20221026
Date: Thu, 27 Oct 2022 20:48:49 +0000
Message-ID: <197798.c1294046822@nixpkgs.nixlore.dev>
In-Reply-To: <197798@nixpkgs.nixlore.dev>
References: <197798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197798#issuecomment-1294046822
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `SDL`/`SDL2` headers should always be included as `<SDL/SDL.h>` / `<SDL2/SDL.h>`. Sometimes build systems avoid `SDL{,2}/` prefix by extending the include search path. Not sure where it's supposed to happen in `eduke32`.

I suggest fixing headers locally as:
```diff
--- a/pkgs/games/eduke32/default.nix
+++ b/pkgs/games/eduke32/default.nix
@@ -57,6 +57,11 @@ in stdenv.mkDerivation rec {
       substituteInPlace source/glad/src/$f \
         --replace libGL.so ${libGL}/lib/libGL.so
     done
+
+    substituteInPlace source/imgui/src/imgui_impl_sdl.cpp \
+        --replace '#include <SDL.h>' '#include <SDL2/SDL.h>' \
+        --replace '#include <SDL_syswm.h>' '#include <SDL2/SDL_syswm.h>' \
+        --replace '#include <SDL_vulkan.h>' '#include <SDL2/SDL_vulkan.h>'
   '';

   makeFlags = [
```
WDYT?
