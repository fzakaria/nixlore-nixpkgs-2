From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Sat, 19 Mar 2022 15:15:57 +0000
Message-ID: <136166.c1073027770@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#issuecomment-1073027770
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7bcb373a99a745916e93e483573717c87377fbf5 `SDL2: 2.0.14 -> 2.0.20` broke `fheroes2` build (`sdl2-config` can't ind SDL2_mixer headers`):
```
fheroes2> g++ -c -MD audio.cpp -I/nix/store/mh3sx4ac4nsrpsx60qmc3wp5j1l5cc0m-SDL2-2.0.20-dev/include/SDL2 -D_REENTRANT -std=c++11 -O3  -fsigned-char -pthread -Wall -Wextra -Wpedantic -Wfloat-conversion -Wshadow -Wfloat-equal -Wredundant-decls -Wdouble-promotion -Wunused -Wuninitialized -Werror -I../thirdparty/libsmacker
fheroes2> audio.cpp:30:10: fatal error: SDL_mixer.h: No such file or directory
fheroes2>    30 | #include <SDL_mixer.h>
fheroes2>       |          ^~~~~~~~~~~~~
fheroes2> compilation terminated.
fheroes2> make[2]: *** [Makefile:32: audio.o] Error 1
```
