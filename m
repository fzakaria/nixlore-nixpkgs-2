From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Wed, 23 Aug 2023 05:30:43 +0000
Message-ID: <247401.c1689305450@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1689305450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the slow reply.

> just in case you have time, would you mind looking at this? Perhaps I missed somethign and you seem to be more experienced with libc %)

I read the release notes and subject lines of all the commits since 2.37.
- 17% of the commits are specific to GNU Hurd :thinking:
- Nothing nixpkgs-specific jumped out at me.

> x86_64-linux only, for now

Built (6986 derivations):
- [x] `x86_64-linux` workstation packageset
- [x] `powerpc64le-linux` workstation packageset
- [x] `aarch64-linux` laptop packageset (cross from `x86_64-linux`)
- [x] `mips64el-linux` mixed `n32`/`64` router packageset (cross from `x86_64-linux`)
- [x] `pkgs.tests.cross.sanity`

However, with that said: I have the `nix` `aws` integration disabled in my tree (slows down rebuilds) and currently the tests for `libaws-cpp-sdk-s3.so` [is segfaulting](https://gist.github.com/GrahamcOfBorg/65a0f2e9602ab8808b5110bf69152cc4):

```
[ 91%] Built target aws-cpp-sdk-s3
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/jf7vyw3y1ffkqsg9fnw0qk7736qcwyki-aws-sdk-cpp-1.11.118.drv' failed with exit code 2;
       last 10 log lines:
       > [ 90%] Linking CXX executable aws-cpp-sdk-core-tests
       > 1.11.118
       > Segmentation fault
       > make[2]: *** [tests/aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/build.make:968: tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests] Error 1
       > make[2]: *** Deleting file 'tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests'
       > make[1]: *** [CMakeFiles/Makefile2:442: tests/aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 91%] Linking CXX shared library libaws-cpp-sdk-s3.so
       > [ 91%] Built target aws-cpp-sdk-s3
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/jf7vyw3y1ffkqsg9fnw0qk7736qcwyki-aws-sdk-cpp-1.11.118.drv'.
```

Let's roll the dice again....

@ofborg eval
