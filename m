From: "TheRedHerring95" <TheRedHerring95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sun, 27 Apr 2025 07:51:05 +0000
Message-ID: <244934.c2833274859@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2833274859
X-GitHub-Login: TheRedHerring95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, @azban ; had some health and other stuff going on and haven't had time while in a headspace to check this out to a level I was happy to come back for more help until now. 

Escaped the strings and I'm now getting the following error:
```
In /nix/store/a15gzx87zhnd0kbqs9kflhy1l631811d-handbrake/bin/handbrake line 6:
LD_LIBRARY_PATH=/run/opengl-driver/lib:${LD_LIBRARY_PATH-} ${lib.getExe pkgs.handbrake} "$@"
                                                           ^--------------------------^ SC2154 (warning): lib is referenced but not assigned.


For more information:
  https://www.shellcheck.net/wiki/SC2154 -- lib is referenced but not assigned.
error: builder for '/nix/store/p7424qjkgvamhzk3m39y5gp6yacsf6jg-handbrake.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ch4cr5nbiqny09ls2lv606wv0sb3a2z7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bbpbgqpzbypjajm2a8fxs4313skmzn2z-nixos-system-Betha-Nix-24.11.717296.5630cf13ccea.drv' failed to build

```
Not sure if I need to assign it elsewhere to use lib.getExe (or if so, how), or if there's something else that needs to be done. I managed to get it to install without that section, but it still didn't appear to be have the ability to do NVENC. I also wasn't sure I just needed to add Handbrake to the list separately, but that didn't seem to fix the problem either. 

Sorry if it seems like it's a stupid user error thing, I'm just beating my head against a wall on it and trying to figure out where I'm going wrong on it. Plus, if my stupidity can help someone else narrow it down later, then it'll be worth being the idiot.
