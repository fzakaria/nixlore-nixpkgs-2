From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkeyfinder: 2.1 -> 2.2.4
Date: Tue, 02 Feb 2021 09:51:30 +0000
Message-ID: <111633.c771512283@nixpkgs.nixlore.dev>
In-Reply-To: <111633@nixpkgs.nixlore.dev>
References: <111633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111633#issuecomment-771512283
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone with knowledge of CMake explain why I see
> 
> ```
> running tests
> check flags: SHELL=/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash VERBOSE=y test
> Running tests...
> /nix/store/mzbylj1zprn18m7h2nsf6vmfafkvz54r-cmake-3.19.3/bin/ctest --force-new-ctest-process
> Test project /build/source/build
> No tests were found!!!
> ```

If you look at the lines before, you'll see the actual issue:

```
[100%] Linking CXX executable keyfinder-tests
/build/source/build/tests/keyfinder-tests: error while loading shared libraries: libkeyfinder.so: cannot open shared object file: No such file or directory
/build/source/build/tests/keyfinder-tests: error while loading shared libraries: libkeyfinder.so: cannot open shared object file: No such file or directory
[100%] Built target keyfinder-tests
```
