From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Mon, 19 Dec 2022 07:10:59 +0000
Message-ID: <206482.c1357193421@nixpkgs.nixlore.dev>
In-Reply-To: <206482@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#issuecomment-1357193421
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 

To test the standalone binary, we have to build this with `-Hall` to generate the binary. It will be an extra build step, but do you still want me to do so?

```console
$ cmake -Bbuild
$ cmake --build build
[ 50%] Building CXX object CMakeFiles/Glob.dir/source/glob.cpp.o
[100%] Linking CXX static library libglob.a
[100%] Built target Glob

$ cmake -Hall -Bbuild
$ cmake --build build
[ 25%] Building CXX object _deps/glob-build/CMakeFiles/Glob.dir/source/glob.cpp.o
[ 50%] Linking CXX static library libglob.a
[ 50%] Built target Glob
[ 75%] Building CXX object standalone/CMakeFiles/GlobStandalone.dir/source/main.cpp.o
[100%] Linking CXX executable glob
[100%] Built target GlobStandalone
```
