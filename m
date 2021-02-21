From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falcon: 2013-09-19 -> unstable-2018-10-23
Date: Sun, 21 Feb 2021 22:41:58 +0000
Message-ID: <108040.c782941290@nixpkgs.nixlore.dev>
In-Reply-To: <108040@nixpkgs.nixlore.dev>
References: <108040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108040#issuecomment-782941290
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108040` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- falcon

Same issue:
```
builder for '/nix/store/5i8sb1dn40mz9fagsmc882l6b18jkqpl-falcon-unstable-2018-10-23.drv' failed with exit code 2; last 10 log lines:
  [ 24%] Building CXX object engine/CMakeFiles/falcon_engine.dir/symtab.cpp.o
  [ 25%] Building CXX object engine/CMakeFiles/falcon_engine.dir/syntree.cpp.o
  /build/source/engine/stringstream.cpp: In member function 'virtual bool Falcon::StringStream::errorDescription(Falcon::String&) const':
  /build/source/engine/stringstream.cpp:204:13: error: narrowing conversion of '-1' from 'int' to 'long long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]
    204 |       case -1: description = "Out of Memory"; return true;
        |             ^
  make[2]: *** [engine/CMakeFiles/falcon_engine.dir/build.make:1057: engine/CMakeFiles/falcon_engine.dir/stringstream.cpp.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:1065: engine/CMakeFiles/falcon_engine.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
```
