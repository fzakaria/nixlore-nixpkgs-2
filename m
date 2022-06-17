From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 14:32:49 +0000
Message-ID: <177021.c1158932155@nixpkgs.nixlore.dev>
In-Reply-To: <177021@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#issuecomment-1158932155
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion yes, RStudio is broken in 22.05. The used version is more than one year old and the same error occur on fedora and arch linux.  As I mentioned in the Pull-Request, the build of the old version is not possible because of a stricter behaviour of gcc 11 an above:
See [here](https://hydra.nixos.org/log/wlw4ba7rzharm7g3rp1f2xz2r8b0xg7s-RStudio-1.4.1717.drv)

```
In file included from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/signal.h:328,
                 from /build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:8039,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:10827:58: error: call to non-'constexpr' function 'long int sysconf(int)'
10827 |     static constexpr std::size_t sigStackSize = 32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ;
      |                                                          ^~~~~~~~~~~
In file included from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/bits/sigstksz.h:24,
                 from /nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/signal.h:328,
                 from /build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:8039,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/nix/store/jxppx178fi32y7p52mkmrzvxyxm3xfca-glibc-2.34-210-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
  640 | extern long int sysconf (int __name) __THROW;
      |                 ^~~~~~~
In file included from /build/source/src/cpp/tests/cpp/tests/TestMain.hpp:24,
                 from /build/source/src/cpp/tests/cpp/tests/TestMain.cpp:19:
/build/source/src/cpp/tests/cpp/tests/vendor/catch.hpp:10886:45: error: size of array 'altStackMem' is not an integral constant-expression
10886 |     char FatalConditionHandler::altStackMem[sigStackSize] = {};
      |                                             ^~~~~~~~~~~~
make[2]: *** [src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/build.make:76: src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/__/tests/cpp/tests/TestMain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:433: src/cpp/shared_core/CMakeFiles/rstudio-shared-core-tests.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

Also R and its libraries changed in release-22.05 so there are additional errors which does not occur in the hydra build, but in my first attempt to fix it. So it is easier to upgrade the whole version.

I am using RStudio already on release-22.05 and tested it there mainly. It works as intended.
