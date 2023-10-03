From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Tue, 03 Oct 2023 18:36:26 +0000
Message-ID: <258301.c1745517609@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#issuecomment-1745517609
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a patch to fix building on Darwin: [0001-dosbox-x-Enable-on-Darwin.patch.txt](https://github.com/NixOS/nixpkgs/files/12795348/0001-dosbox-x-Enable-on-Darwin.patch.txt)

But I can't run the resulting binary on my 10.13 system:
```
dyld: Symbol not found: __objc_empty_cache
  Referenced from: /nix/store/09lrr2yf432m52ihv4m4gz4d27w2d4lw-dosbox-x-2023.09.01/bin/dosbox-x
  Expected in: /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon
 in /nix/store/09lrr2yf432m52ihv4m4gz4d27w2d4lw-dosbox-x-2023.09.01/bin/dosbox-x
```

This *might* be because building this needs the 11.0 SDK for [`futimens`](https://github.com/joncampbell123/dosbox-x/blob/a641673b16099d0ba0fedb64da311c12a0b1aced/src/dos/drive_local.cpp#L2859-L2867), and newer versions of `Carbon` might pull in `libobjc` while my system-shipped one doesn't? I'm not sure.

I tried to change the `#ifdef` there so `futimens` isn't needed and the regular SDK can be used, but that gives a compile error that I don't understand:
```
clang++ -DHAVE_CONFIG_H -I. -I../..  -I../../include -I../../src/aviwriter "-DRESDIR=\"\"" -I../../src -I../../src/libs/mt32 -Wno-int-to-void-pointer-cast   -Wno-address-of-packed-member   -Wno-format-zero-length   -Wno-missing-field-initializers   -Wno-strict-aliasing   -Wno-implicit-fallthrough   -Wno-deprecated-declarations   -Wconversion-null   -Wsign-promo   -pedantic   -Wunused   -Wextra   -Wall   -I/usr/local/include -D_THREAD_SAFE -I/nix/store/4p0574y0y85qiw5m6pg826x3p5dr9ic6-SDL2-2.28.3-dev/include -I/nix/store/4p0574y0y85qiw5m6pg826x3p5dr9ic6-SDL2-2.28.3-dev/include/SDL2 -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source/vs/sdlnet/linux-host/include -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source/vs/sdlnet/linux-host/include/SDL -I/nix/store/q1x1h7n9d3yycf2j8z5q9aad96n2n5yg-freetype-2.13.1-dev/include/freetype2 -I/nix/store/s05ika6ljwa38c1r08l67dyk46sd24ih-glib-2.76.4-dev/include/glib-2.0 -I/nix/store/ag37hpnacgwm4ci76hdr38jkdl17yrdb-glib-2.76.4/lib/glib-2.0/include -I/nix/store/y28n2cs6v575ia8bn279pqzc8wqjmn9v-libslirp-4.7.0/include/slirp -I/nix/store/6np6h2dnkhjl08b61wybs1yn3m17kddz-ffmpeg-5.1.3-dev/include  -g -std=gnu++14  -O2 -msse  -Wall   -Wextra   -Wunused   -pedantic   -Wsign-promo   -Wconversion-null   -Wno-deprecated-declarations   -Wno-implicit-fallthrough   -Wno-strict-aliasing   -Wno-missing-field-initializers   -Wno-format-zero-length   -Wno-address-of-packed-member   -Wno-int-to-void-pointer-cast  -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source/vs/sdlnet/linux-host/include -I/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source/vs/sdlnet/linux-host/include/SDL  -c -o sdl_mapper.o sdl_mapper.cpp
sdl_mapper.cpp:5472:61: error: expected unqualified-id
    mainMenu.get_item("hostkey_mapper").check(hostkeyalt==0).set_text("Mapper-defined: "+mapper_keybind).refresh_item(mainMenu);
                                                            ^
1 error generated.
make[3]: *** [Makefile:442: sdl_mapper.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-dosbox-x-2023.09.01.drv-0/source/src/gui'
```

---

Could you apply the patch file above + the following in a separate commit and let the OfBorg builder test if the produced binary works on Darwin? If the x86_64-darwin run manages to build `dosbox-x` but happens to have the same issue in `dosbox-x.passthru.tests` that I had, then just revert the commit & we'll consider Darwin support beyond our capabilities for now (unless someone with a newer Darwin box wants to figure this out).

```nix
  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    # Version output on stderr, program returns status code 1
    command = "${finalAttrs.meta.mainProgram} -version 2>&1 || true";
  }; 
```
