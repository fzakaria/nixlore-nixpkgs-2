From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Sun, 18 Aug 2024 22:58:15 +0000
Message-ID: <214906.c2295424871@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2295424871
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 921bd99f8de553bd45be0ed298619589f2b7fee4 `wayland-scanner: split from wayland` broke `aquamarine` build in `staging` as:

```
$ nix build --no-link -f. -L aquamarine
...
aquamarine> Running phase: buildPhase
aquamarine> build flags: -j16 SHELL=/nix/store/srq8ja7vpm3b95p2rhw149mx9pbfaqrv-bash-5.2p32/bin/bash
aquamarine> [  3%] Generating /build/source/protocols/xdg-shell.cpp, /build/source/protocols/xdg-shell.hpp
aquamarine> [  7%] Generating /build/source/protocols/linux-dmabuf-v1.cpp, /build/source/protocols/linux-dmabuf-v1.hpp
aquamarine> [ 11%] Generating /build/source/protocols/wayland.cpp, /build/source/protocols/wayland.hpp
aquamarine> Couldn't load proto
aquamarine> make[2]: *** [CMakeFiles/aquamarine.dir/build.make:74: /build/source/protocols/wayland.cpp] Error 1
aquamarine> make[2]: *** Waiting for unfinished jobs....
aquamarine> make[1]: *** [CMakeFiles/Makefile2:85: CMakeFiles/aquamarine.dir/all] Error 2
aquamarine> make: *** [Makefile:136: all] Error 2
```
