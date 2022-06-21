From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] koreader: build from source
Date: Tue, 21 Jun 2022 03:57:00 +0000
Message-ID: <178320.c1161228520@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320#issuecomment-1161228520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still WIP but very close now.  Outstanding issues:

1. I've had to disable `lua-Spore` because it wants `luajson`, which is not vendored by `koreader`.  I've added a `luaPackages.luajson` expression, but I can't seem to get koreader's build process to recognize it.  Obviously this must be fixed before merging; I will revisit this.

2. Resolved
Apparently a nix sandbox escape (!?!?!) by cmake. I'm getting cmake errors which show the outside-the-sandbox paths (`/tmp/nix-build-XXX`), which cmake shouldn't even be able to see in the first place.  This requires further investigation.

koreader> CMake Error: The source "/build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/CMakeLists.txt" does not match the source **"/tmp/nix-build-koreader-2022.05.1.drv-1/** source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/CMakeLists.txt" used to generate cache.  Re-run cmake with a different source directory.

Context:
```
koreader> [ 62%] No configure step for 'lua-rapidjson'
koreader> [ 75%] Performing build step for 'lua-rapidjson'
koreader> rapidjson 0.7.1-1 depends on lua >= 5.1 (5.2-1 provided by VM)
koreader> CMake Error: The current CMakeCache.txt directory /build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/build.luarocks/CMakeCache.txt is different than the directory /tmp/nix-build-koreader-2022.05.1.drv-1/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/build.luarocks where CMakeCache.txt was created. This may result in binaries being created in the wrong place. If you are not sure, reedit the CMakeCache.txt
koreader> CMake Error: The source "/build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/CMakeLists.txt" does not match the source "/tmp/nix-build-koreader-2022.05.1.drv-1/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu/lua-rapidjson-prefix/src/lua-rapidjson/CMakeLists.txt" used to generate cache.  Re-run cmake with a different source directory.
koreader> Error: Build error: Failed cmake.
koreader> make[4]: *** [CMakeFiles/lua-rapidjson.dir/build.make:86: lua-rapidjson-prefix/src/lua-rapidjson-stamp/lua-rapidjson-build] Error 1
koreader> make[4]: Leaving directory '/build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu'
koreader> make[3]: *** [CMakeFiles/Makefile2:83: CMakeFiles/lua-rapidjson.dir/all] Error 2
koreader> make[3]: Leaving directory '/build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu'
koreader> make[2]: *** [Makefile:91: all] Error 2
koreader> make[2]: Leaving directory '/build/source/base/thirdparty/lua-rapidjson/build/x86_64-unknown-linux-gnu'
koreader> make[1]: *** [Makefile.third:712: build/x86_64-unknown-linux-gnu/rocks/lib/luarocks/rocks/rapidjson/0.7.1-1/rapidjson-0.7.1-1.rockspec] Error 2
koreader> make[1]: Leaving directory '/build/source/base'
koreader> make: *** [Makefile:128: base/build/x86_64-unknown-linux-gnu/luajit] Error 2
```
Root cause was the fact that [I am very stupid](https://github.com/NixOS/nixpkgs/pull/178320/commits/6487964ad8dc606cb9c14647b3d4c94d09439f64).
