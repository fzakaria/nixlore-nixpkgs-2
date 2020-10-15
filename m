From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devilutionx fails to build on master and release-20.09
Date: Thu, 15 Oct 2020 21:17:35 +0000
Message-ID: <98242.c709595636@nixpkgs.nixlore.dev>
In-Reply-To: <98242@nixpkgs.nixlore.dev>
References: <98242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98242#issuecomment-709595636
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disregard my previous messages, I think I misunderstood the problem. 

To sum up: Building devilutionx with static SDL2 is to be avoided, but build with dynamic SDL2 is currently broken. 

I tried different ideas:
- reverting [the commit](https://github.com/NixOS/nixpkgs/commit/57908c1624f93fd5c77b5d6cd094ab6bca8577e8) that broke the build
- setting different flags in CMake (`set(SDL2_DYNAMIC TRUE)` in `FindSDL2.cmake`), 

But I always get this message:
```
make[2]: *** No rule to make target '/nix/store/gs1y2f04ljx7gy7cz8l4nqad5zxlb47x-SDL2-2.0.12/lib/libSDL2main.a', needed by 'devilutionx'.  Stop.
```

Finally and in desperation, I modified [SDL2/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/SDL2/default.nix#L93) to look like this:

```
  postInstall = ''
    moveToOutput lib/libSDL2main.a "$dev"
    if [ "$dontDisableStatic" -eq "1" ]; then
      rm $out/lib/*.la
    else
      rm $out/lib/*.a
    fi
    moveToOutput bin/sdl2-config "$dev"
    cp $dev/lib/libSDL2main.a $out/lib/
  '';
```
So I added the first and the last line, and it works.

Does any one has a better idea?
