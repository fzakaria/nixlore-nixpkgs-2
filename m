From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 05 Jun 2024 03:32:39 +0000
Message-ID: <174113.c2148788396@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2148788396
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting the libraries with
```bash
for lib in SDL SDL_image SDL_mixer; do
  export LD_LIBRARY_PATH="${LD_LIBRARY_PATH-}${LD_LIBRARY_PATH:+:}$(nix-build "<nixpkgs>" --no-out-link -A $lib)/lib"
done
```
seems to influence it, as it starts complaining about `wrong ELF class: ELFCLASS64`.
```bash
> BOX86_LOG=1 box86 $(nix-build '<nixpkgs>' -A pkgs.vectoroids --system i686-linux --no-out-link)/bin/vectoroids                                                                  05:22:10
Debug level is 1
Dynarec for ARMv8, with extension: HALF FAST_MULT EDSP NEON VFPv4 IDIVA AES PMULL PageSize:4096 Running on Neoverse-N1 with 4 Cores
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Using default BOX86_LD_LIBRARY_PATH: ./:lib/:lib32/:x86/:i686/
Using default BOX86_PATH: ./:bin/
Counted 105 Env var
Looking for /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids
Rename process to "vectoroids"
Error initializing native libSDL-1.2.so.0 (last dlerror is libSDL-1.2.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/larw11ibzfichszy5qq59g3x3lpbq7s1-SDL-1.2.15/lib/libSDL-1.2.so.0
Using native(wrapped) libpthread.so.0
Error initializing native libSDL_mixer-1.2.so.0 (last dlerror is libSDL_mixer-1.2.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/82dbpsa8r68z5zq5nq2c41x73j55l5ln-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0
Error initializing native libSDL_image-1.2.so.0 (last dlerror is libSDL_image-1.2.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/78x0hzdk604nqnc51zzd8y1xx648xks7-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux.so.2
Using native(wrapped) librt.so.1
[...]

> for lib in SDL SDL_image SDL_mixer; do                            
  export LD_LIBRARY_PATH="${LD_LIBRARY_PATH-}${LD_LIBRARY_PATH:+:}$(nix-build "<nixpkgs>" --no-out-link -A $lib)/lib"                               
done

> BOX86_LOG=1 box86 $(nix-build '<nixpkgs>' -A pkgs.vectoroids --system i686-linux --no-out-link)/bin/vectoroids                                                                                    05:23:23
Debug level is 1
Dynarec for ARMv8, with extension: HALF FAST_MULT EDSP NEON VFPv4 IDIVA AES PMULL PageSize:4096 Running on Neoverse-N1 with 4 Cores
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Using default BOX86_LD_LIBRARY_PATH: ./:lib/:lib32/:x86/:i686/
Using default BOX86_PATH: ./:bin/
Counted 106 Env var
Looking for /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0/bin/vectoroids
Rename process to "vectoroids"
Error initializing native libSDL-1.2.so.0 (last dlerror is libSDL-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/larw11ibzfichszy5qq59g3x3lpbq7s1-SDL-1.2.15/lib/libSDL-1.2.so.0
Using native(wrapped) libpthread.so.0
Error initializing native libSDL_mixer-1.2.so.0 (last dlerror is libSDL_mixer-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/82dbpsa8r68z5zq5nq2c41x73j55l5ln-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0
Error initializing native libSDL_image-1.2.so.0 (last dlerror is libSDL_image-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/78x0hzdk604nqnc51zzd8y1xx648xks7-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux.so.2
[...]
```
this [should work without chroot](https://github.com/ptitSeb/box64/issues/311#issuecomment-1134207580) (wrong, box86 will only not nee chroot in armv7l-linux), so  we just need to get the 32 bit arm libraries and point at them
This doesn't seem to work tho:
```bash
 for lib in SDL SDL_image SDL_mixer; do                                                                                                                                         
  export LD_LIBRARY_PATH="${LD_LIBRARY_PATH-}${LD_LIBRARY_PATH:+:}$(nix-build "<nixpkgs>" --argstr system "i686-linux" --no-out-link -A $lib)/lib"
done
```
Maybe [`BOX86_LD_LIBRARY_PATH`](https://ptitseb.github.io/box86/USAGE.html) should be used as well, but couldn't get it to do anything yet
