From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build darwin packages depending on SkyLight private framework on Big Sur
Date: Sat, 05 Dec 2020 12:14:44 +0000
Message-ID: <105964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105964
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain a couple darwin packages (yabai & spacebar) that depend on `/System/Library/PrivateFrameworks/SkyLight.framework`.  
Since upgrading to Big Sur, I now see these errors when trying to build:  
```
building '/nix/store/kx8vmzgkfdqs6m5cfl5k88z0lqvrp426-yabai-3.3.5.drv'...
unpacking sources
unpacking source archive /nix/store/lzvs4dll6s0amxvdlsw37hh8p3fmzbwj-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash
rm -rf ./bin
clang ./src/osax/loader.m -shared -O2 -mmacosx-version-min=10.13 -o ./src/osax/loader -framework Foundation
clang ./src/osax/payload.m -shared -fPIC -O2 -mmacosx-version-min=10.13 -o ./src/osax/payload -framework Foundation -framework Carbon
clang ./src/osax/mach_bootstrap.c -shared -fPIC -O2 -mmacosx-version-min=10.13 -o ./src/osax/mach_bootstrap -framework Carbon -lpthread
./src/osax/mach_bootstrap.c:31:5: warning: implicit declaration of function 'pthread_create_from_mach_thread' is invalid in C99 [-Wimplicit-function-declaration]
    pthread_create_from_mach_thread(&thread, NULL, &mach_load_payload, NULL);
    ^
1 warning generated.
xxd -i -a ./src/osax/loader ./src/osax/sa_loader.c
xxd -i -a ./src/osax/payload ./src/osax/sa_payload.c
xxd -i -a ./src/osax/mach_bootstrap ./src/osax/sa_mach_bootstrap.c
rm -f ./src/osax/loader
rm -f ./src/osax/payload
rm -f ./src/osax/mach_bootstrap
mkdir -p ./bin
clang src/manifest.m src/osax/sa_loader.c src/osax/sa_payload.c src/osax/sa_mach_bootstrap.c -std=c99 -Wall -g -O0 -fvisibility=hidden -mmacosx-version-min=10.13 -F/System/Library/PrivateFrameworks -framework Carbon -framework Cocoa -framework CoreServices -framework SkyLight -framework ScriptingBridge -o bin/yabai
ld: framework not found SkyLight
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:59: bin/yabai] Error 1
builder for '/nix/store/kx8vmzgkfdqs6m5cfl5k88z0lqvrp426-yabai-3.3.5.drv' failed with exit code 2
error: build of '/nix/store/kx8vmzgkfdqs6m5cfl5k88z0lqvrp426-yabai-3.3.5.drv' failed
```

**To Reproduce**
`nix-build -A yabai`

**Expected behavior**
The package builds successfully.

**Additional context**
I've been trying to understand what's changed and how I can fix this. Despite maintaining 2 darwin packages, I'll admit my knowledge of the build toolchain is limited. I've been digging around nixpkgs and looking at things like `__propagatedImpureHostDeps` and trying a few things out, but I've had no luck yet. I can see SkyLight is here on my system: `/System/Library/PrivateFrameworks/SkyLight.framework`, I just can't work out how to expose that in the build.


**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(cmacrae): `"darwin, nixpkgs-21.03pre255633.c00959877fb"`
 - nixpkgs: `/Users/cmacrae/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105964
