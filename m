From: "jasonwhite" <jasonwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Thu, 10 Dec 2020 05:57:15 +0000
Message-ID: <106503.c742260102@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-742260102
X-GitHub-Login: jasonwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same exact problem after the most recent Steam update (or was it a TF2 update?). Suspecting that it is probably failing to load some file from the Nix store, I ran Steam with:
```
$ strace -f -e trace=%file steam 2> steam.log
```
Poking through the (huge) log looking for `ENOENT` errors, I discovered several failures to find either `libGLX_nvidia.so.0` or `libGLX_indirect.so.0`:
```
[...snip...]
[pid 11180] openat(AT_FDCWD, "/nix/store/7943wlbwhlmkcwmcgclvnf3y0y287j47-glibc-2.30/lib/libGLX_nvidia.so.0", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...snip...]
[pid 11180] openat(AT_FDCWD, "/nix/store/7943wlbwhlmkcwmcgclvnf3y0y287j47-glibc-2.30/lib/libGLX_indirect.so.0", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...snip...]
```
Obviously, glibc doesn't contain `libGLX_*.so.0`, but that's the last location on the search path.

Oddly, Steam itself finds `libGLX_nvidia.so.0` just fine in `/run/opengl-driver/lib`, but the `TF2` executable doesn't. TF2 is a 32-bit binary, so it should really be looking in `/run/opengl-driver-32/lib`. There's probably a problem with the TF2 game RPATH that prevents it from searching in `/run/opengl-driver-32/lib`. I suspect Valve inadvertently changed something in the build process that removed this from the RPATH.

Setting `LD_LIBRARY_PATH=/run/opengl-driver-32/lib` before opening `steam` didn't seem to help. (Does Steam not let games inherit environment variables?)

Here's a hacky workaround that I used to verify this is the issue:
 1. In a text editor, open up `~/.local/.local/share/Steam/steamapps/common/Team Fortress 2/hl2.sh`.
 2. Prepend `LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/opengl-driver-32/lib"` to `${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"`
 3. Launch the game. No need to restart Steam.

(Disclaimer: Since this is editing game files, it might lead to triggering VAC, but I don't really know for sure. I guess I'll find out!)

So far it looks like the ball is in Valve's court to fix this, although maybe NixOS could employ a less hacky workaround.
