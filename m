From: "torx-cz" <torx-cz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Build failure] zeroad / 0ad - nixos-unstable
Date: Mon, 24 Oct 2022 13:50:22 +0000
Message-ID: <197553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197553
X-GitHub-Login: torx-cz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build zeroad - I used command below:
``` bash
nix-shell -p zeroad -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/0e6df35f39651504249a05191f9a78d251707e22.tar.gz
```
_Note:_ [0e6df35f39651504249a05191f9a78d251707e22](https://github.com/NixOS/nixpkgs/commits/nixos-unstable) is current unstable head

### Build log
Gist - [zeroad-build-log.txt](https://gist.github.com/torx-cz/bce2542c7684eca4eaaad79b2fcafbc2)
```
...
ArchiveBuilder.cpp
CConsole.cpp
CLogger.cpp
CStr.cpp
CStrIntern.cpp
CacheLoader.cpp
Compress.cpp
ConfigDB.cpp
DllLoader.cpp
Errors.cpp
FileIo.cpp
Filesystem.cpp
GUID.cpp
Game.cpp
Atlas.cpp
CmdLineArgs.cpp
Config.cpp
GameSetup.cpp
../../../source/ps/GameSetup/GameSetup.cpp:89:10: fatal error: X11/Xlib.h: No such file or directory
   89 | #include <X11/Xlib.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[1]: *** [engine.make:335: obj/engine_Release/GameSetup.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:117: engine] Error 2
error: builder for '/nix/store/8af6a5l4y64wkam3jv8qgrf7xy7yw22j-0ad-0.0.26.drv' failed with exit code 2;
       last 10 log lines:
       > CmdLineArgs.cpp
       > Config.cpp
       > GameSetup.cpp
       > ../../../source/ps/GameSetup/GameSetup.cpp:89:10: fatal error: X11/Xlib.h: No such file or directory
       >    89 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make[1]: *** [engine.make:335: obj/engine_Release/GameSetup.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make: *** [Makefile:117: engine] Error 2
       For full logs, run 'nix log /nix/store/8af6a5l4y64wkam3jv8qgrf7xy7yw22j-0ad-0.0.26.drv'.
error: 1 dependencies of derivation '/nix/store/llf2c8va96y5xzam32s4xqzjjv2aby3v-zeroad-0.0.26.drv' failed to build
```
### Additional context
Also tried on current [master](https://github.com/NixOS/nixpkgs/commits/f93f9f43c6b3347b2091a8a41421d31e84cb9275) - and same result - build failed
``` bash
nix-shell -p zeroad -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
```
### Notify maintainers
@chvp

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.05 (Quokka), 22.05.3620.e06bd4b64bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197553
