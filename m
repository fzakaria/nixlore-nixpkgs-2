From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Wed, 11 Nov 2020 09:03:06 +0000
Message-ID: <103160.c725297929@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-725297929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103160` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jpeg-xl
```
/tmp/nix-build-jpeg-xl-2020-10-29-8f2e0857.drv-0/jpeg-xl-8f2e085/lib/extras/codec_apng.cc:222:13: error: use of undeclared identifier 'fmemopen'; did you mean 'freopen'?
  if (!(f = fmemopen((void*)bytes.data(), bytes.size(), "rb"))) {
            ^~~~~~~~
            freopen
/nix/store/h144jawqa92rqjhaahrsikq5j2dwkh5n-Libsystem-osx-10.12.6/include/stdio.h:248:7: note: 'freopen' declared here
FILE    *freopen(const char * __restrict, const char * __restrict,
         ^
/tmp/nix-build-jpeg-xl-2020-10-29-8f2e0857.drv-0/jpeg-xl-8f2e085/lib/extras/codec_apng.cc:222:22: error: cannot initialize a parameter of type 'const char *' with an rvalue of type 'void *'
  if (!(f = fmemopen((void*)bytes.data(), bytes.size(), "rb"))) {
                     ^~~~~~~~~~~~~~~~~~~
/nix/store/h144jawqa92rqjhaahrsikq5j2dwkh5n-Libsystem-osx-10.12.6/include/stdio.h:248:38: note: passing argument to parameter here
FILE    *freopen(const char * __restrict, const char * __restrict,
                                        ^
2 errors generated.
make[2]: *** [lib/CMakeFiles/jxl_extras-static.dir/build.make:160: lib/CMakeFiles/jxl_extras-static.dir/extras/codec_apng.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1180: lib/CMakeFiles/jxl_extras-static.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
```
