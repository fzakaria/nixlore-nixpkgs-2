From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix fails to build on Hydra (aarch64-darwin)
Date: Sat, 21 Jan 2023 11:17:34 +0000
Message-ID: <202251.c1399231492@nixpkgs.nixlore.dev>
In-Reply-To: <202251@nixpkgs.nixlore.dev>
References: <202251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202251#issuecomment-1399231492
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had the same failure on recent master ([68403fe04f6c85853ddd389c9e58dd9b9c8b0a36](https://github.com/NixOS/nixpkgs/commit/68403fe04f6c85853ddd389c9e58dd9b9c8b0a36))

```
[ 93%] Linking CXX shared library libaws-cpp-sdk-s3.dylib
[ 93%] Built target aws-cpp-sdk-s3
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/pwc13flk4yzzgmj8xwmkpnkbac5hiili-aws-sdk-cpp-1.9.294.drv' failed with exit code 2;
       last 10 log lines:
       > [  FAILED  ] DirectoryTreeTest.CreateDirectoryIfNotExistedTest
       >
       > 11 FAILED TESTS
       > make[2]: *** [aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/build.make:881: aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests] Error 1
       > make[2]: *** Deleting file 'aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests'
       > make[1]: *** [CMakeFiles/Makefile2:396: aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 93%] Linking CXX shared library libaws-cpp-sdk-s3.dylib
       > [ 93%] Built target aws-cpp-sdk-s3
```

will try to restart and see if it helps

EDIT: didn't help
