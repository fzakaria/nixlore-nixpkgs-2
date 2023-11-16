From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Thu, 16 Nov 2023 02:39:26 +0000
Message-ID: <244777.c1813700071@nixpkgs.nixlore.dev>
In-Reply-To: <244777@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#issuecomment-1813700071
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm 
Did you test  the `nix build .\#xeus-cling` locally?
```
error: builder for '/nix/store/md5jjwjw2wj04699m3kdpbdg4gj3i4qb-xeus-cling-0.15.3.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/include/xeus-cling/xoptions.hpp:21:24: note: copy constructor of 'argparser' is implicitly deleted
because base class 'argparse::ArgumentParser' has a deleted copy constructor
       >     struct argparser : public argparse::ArgumentParser
       >                        ^
       > /nix/store/2b054ars50sifp1b5lr7dw1s33iawizq-argparse-3.0/include/argparse/argparse.hpp:1477:3: note: 'ArgumentPar
ser' has been explicitly marked deleted here
       >   ArgumentParser(const ArgumentParser &other) = delete;
       >   ^
       > 1 error generated.
       > make[2]: *** [CMakeFiles/xeus-cling.dir/build.make:146: CMakeFiles/xeus-cling.dir/src/xmagics/executable.cpp.o] E
rror 1
       > make[1]: *** [CMakeFiles/Makefile2:166: CMakeFiles/xeus-cling.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/md5jjwjw2wj04699m3kdpbdg4gj3i4qb-xeus-cling-0.15.3.drv'.
```
