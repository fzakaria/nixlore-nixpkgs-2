From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Sat, 31 Oct 2020 13:54:01 +0000
Message-ID: <102230.c719937293@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-719937293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index bfc2c338769..669ffd7e79b 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
   };

-  nativeBuildInputs = [ pkgconfig wayland ]
-                      ++ optional withVulkan makeWrapper;
+  nativeBuildInputs = [ pkgconfig ]
+                      ++ optional withVulkan makeWrapper
+                      ++ optional stdenv.isLinux wayland;

   buildInputs = [ ffmpeg_3 freetype libxml2 libGLU libGL python3 SDL2 which ]
                 ++ optional enableNvidiaCgToolkit nvidia_cg_toolkit
```

but then it still fails with:

```
mkdir -p "obj/Release"
Converting translation language/Afrikaans/strings.po...
python scripts/build/msgfmt.py --output-file language/Afrikaans/strings.mo language/Afrikaans/strings.po
Converting translation language/Albanian/strings.po...
python scripts/build/msgfmt.py --output-file language/Albanian/strings.mo language/Albanian/strings.po
Converting translation language/Arabic/strings.po...
python scripts/build/msgfmt.py --output-file language/Arabic/strings.mo language/Arabic/strings.po
Creating obj/Release/src/host
mkdir -p "obj/Release/src/host"
Creating obj/Release/src/host/lua-5.3.0/src
mkdir -p "obj/Release/src/host/lua-5.3.0/src"
Creating ../../bin/darwin
mkdir -p "../../bin/darwin"
lapi.c
gcc   -MMD -MP -MP -DNDEBUG -DLUA_COMPAT_MODULE -DLUA_USE_MACOSX -I"../../src/host/lua-5.3.0/src"  -Wall -Wextra -Os -mmacosx-version-min=10.6  -o "obj/Release/src/host/lua-5.3.0/src/lapi.o" -c "../../src/host/lua-5.3.0/src/lapi.c"
/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
make[2]: *** [genie.make:478: obj/Release/src/host/lua-5.3.0/src/lapi.o] Error 127
make[2]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad/3rdparty/genie/build/gmake.darwin'
make[1]: *** [makefile:1675: 3rdparty/genie/bin/darwin/genie] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad'
make: *** [Makefile.libretro:175: build] Error 2
builder for '/nix/store/4x9grac5ba122rv810j7rhgs87ikd6yq-libretro-mame-2020-03-06.drv' failed with exit code 2
error: build of '/nix/store/4x9grac5ba122rv810j7rhgs87ikd6yq-libretro-mame-2020-03-06.drv' failed
```
