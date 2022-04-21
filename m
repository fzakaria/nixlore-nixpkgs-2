From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sumneko 3.1.0 breaks under darwin
Date: Thu, 21 Apr 2022 09:11:08 +0000
Message-ID: <169562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169562
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building the most recent version breaks under darwin

### Steps To Reproduce
`nix-env -ia nixpkgs.sumneko-lua-language-server`

### Additional context
Full log:
```
building '/nix/store/lzp8567dcngr7g69h8468d858aihs15j-sumneko-lua-language-server-3.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/7z0zgvqps00zz5n1s8qxlhvcf1ygkf5s-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j12 -l12 -fcompile/ninja/macos.ninja
[1/60] Compile C   build/macos/obj/source_bee/lua-seri.obj
[2/60] Compile C++ build/macos/obj/source_bee/error.obj
[3/60] Compile C++ build/macos/obj/source_bee/fsevent_osx.obj
[4/60] Compile C++ build/macos/obj/source_bee/endpoint.obj
[5/60] Compile C++ build/macos/obj/source_bee/socket.obj
[6/60] Compile C++ build/macos/obj/source_bee/format.obj
[7/60] Compile C++ build/macos/obj/source_bee/os.obj
[8/60] Compile C++ build/macos/obj/source_bee/subprocess_posix.obj
FAILED: build/macos/obj/source_bee/subprocess_posix.obj
clang++ -MMD -MT build/macos/obj/source_bee/subprocess_posix.obj -MF build/macos/obj/source_bee/subprocess_posix.obj.d -std=c++17 -O2 -Wall -Werror -fvisibility=hidden -mmacosx-version-min=10.15 -I3rd/bee.lua/bee/nonstd -I3rd/bee.lua -DBEE_INLINE -DNDEBUG -Wunguarded-availability -o build/macos/obj/source_bee/subprocess_posix.obj -c 3rd/bee.lua/bee/subprocess/subprocess_posix.cpp
3rd/bee.lua/bee/subprocess/subprocess_posix.cpp:200:13: error: use of undeclared identifier 'posix_spawn_file_actions_addchdir_np'; did you mean 'posix_spawn_file_actions_addinherit_np'?
            posix_spawn_file_actions_addchdir_np(&spawnfile_, cwd);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
            posix_spawn_file_actions_addinherit_np
/nix/store/x9qw47hy8mpczwbvb03vyyn8qb2v27n7-Libsystem-1238.60.2/include/spawn.h:143:5: note: 'posix_spawn_file_actions_addinherit_np' declared here
int     posix_spawn_file_actions_addinherit_np(posix_spawn_file_actions_t *,
        ^
3rd/bee.lua/bee/subprocess/subprocess_posix.cpp:200:63: error: cannot initialize a parameter of type 'int' with an lvalue of type 'const char *'
            posix_spawn_file_actions_addchdir_np(&spawnfile_, cwd);
                                                              ^~~
/nix/store/x9qw47hy8mpczwbvb03vyyn8qb2v27n7-Libsystem-1238.60.2/include/spawn.h:144:6: note: passing argument to parameter here
                int) __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
                   ^
2 errors generated.
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/lzp8567dcngr7g69h8468d858aihs15j-sumneko-lua-language-server-3.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > int     posix_spawn_file_actions_addinherit_np(posix_spawn_file_actions_t *,
       >         ^
       > 3rd/bee.lua/bee/subprocess/subprocess_posix.cpp:200:63: error: cannot initialize a parameter of type 'int' with an lvalue of type 'const char *'
       >             posix_spawn_file_actions_addchdir_np(&spawnfile_, cwd);
       >                                                               ^~~
       > /nix/store/x9qw47hy8mpczwbvb03vyyn8qb2v27n7-Libsystem-1238.60.2/include/spawn.h:144:6: note: passing argument to parameter here
       >                 int) __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
       >                    ^
       > 2 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/lzp8567dcngr7g69h8468d858aihs15j-sumneko-lua-language-server-3.1.0.drv'.
```
### Notify maintainers

@sei40kr the last version bump https://github.com/NixOS/nixpkgs/pull/168929 broke darwin builds

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(lockejan): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/lockejan/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169562
