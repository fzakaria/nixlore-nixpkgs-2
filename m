From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devilutionx fails to build on master and release-20.09
Date: Tue, 22 Sep 2020 06:17:52 +0000
Message-ID: <98242.c696529864@nixpkgs.nixlore.dev>
In-Reply-To: <98242@nixpkgs.nixlore.dev>
References: <98242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98242#issuecomment-696529864
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, looks like SDL2 is silly in a few ways:

* There's no `libSDL2main.a` in any outputs, despite `.la` (libtool) mentioning it, likely to cause problems?
* `SDL2.dev` has a cmake file that contains explicit paths that don't exist:
```console
$ tail -n20 /nix/store/1b6vhbymp2aj48kf3dazf275ad2kyshs-SDL2-2.0.12-dev/lib/cmake/SDL2/sdl2-config.cmake
```
```cmake
  add_library(SDL2::SDL2 SHARED IMPORTED)
  set_target_properties(SDL2::SDL2 PROPERTIES
    INTERFACE_INCLUDE_DIRECTORIES "/nix/store/1b6vhbymp2aj48kf3dazf275ad2kyshs-SDL2-2.0.12-dev/include/SDL2"
    IMPORTED_LINK_INTERFACE_LANGUAGES "C"
    IMPORTED_LOCATION "/nix/store/gs1y2f04ljx7gy7cz8l4nqad5zxlb47x-SDL2-2.0.12/lib/libSDL2.so"
    INTERFACE_LINK_LIBRARIES "${SDL2_EXTRA_LINK_FLAGS}")

  add_library(SDL2::SDL2-static STATIC IMPORTED)
  set_target_properties(SDL2::SDL2-static PROPERTIES
    INTERFACE_INCLUDE_DIRECTORIES "/nix/store/1b6vhbymp2aj48kf3dazf275ad2kyshs-SDL2-2.0.12-dev/include/SDL2"
    IMPORTED_LINK_INTERFACE_LANGUAGES "C"
    IMPORTED_LOCATION "/nix/store/gs1y2f04ljx7gy7cz8l4nqad5zxlb47x-SDL2-2.0.12/lib/libSDL2.a"
    INTERFACE_LINK_LIBRARIES "${SDL2_EXTRA_LINK_FLAGS_STATIC}")

  add_library(SDL2::SDL2main STATIC IMPORTED)
  set_target_properties(SDL2::SDL2main PROPERTIES
    IMPORTED_LINK_INTERFACE_LANGUAGES "C"
    IMPORTED_LOCATION "/nix/store/gs1y2f04ljx7gy7cz8l4nqad5zxlb47x-SDL2-2.0.12/lib/libSDL2main.a")
```

The last two blocks mention ".a" files that don't exist! :(

I'm not sure what might have caused this, but thought I'd share at least this much in case it helps!
(perhaps I should file an issue about this explicitly?)

------

Checker idea: post-build scan for `/nix/store/.../` paths and `stat` them--
files that don't exist in available outputs indicate (possible?) problem as what is happening with SDL2 here.

Actually, paths that aren't in the store at all (or in the build inputs, aka available for use by the builder) indicate some badness? (nix maybe already does this, IIRC?)
Well, anyway... :).
