From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Wed, 31 Aug 2022 15:54:39 +0000
Message-ID: <188322.c1233122915@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1233122915
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was attempting to debug this the other day with @kira64xyz, where we got the following error after removing the `-arch arm64e` flag from the makefile:
```
yabai> ./src/osax/payload.m./src/osax/payload.m::3232::1010::  fatal errorfatal error: : ./src/osax/payload.m:32:10: 'ptrauth.h' file not found'ptrauth.h' file not found
yabai> fatal error
yabai> : 'ptrauth.h' file not found
yabai> #include <ptrauth.h>
yabai>          ^~~~~~~~~~~
yabai> #include <ptrauth.h>
yabai>          ^~~~~~~~~~~
yabai> #include <ptrauth.h>
yabai>          ^~~~~~~~~~~
yabai> 1 error generated.
yabai> 1 error generated.
yabai> 1 error generated.
yabai> make: *** [makefile:24: src/osax/loader_bin.c] Error 1
yabai> make: *** Waiting for unfinished jobs....
yabai> make: *** [makefile:24: src/osax/payload_bin.c] Error 1
yabai> make: *** [makefile:24: src/osax/mach_loader_bin.c] Error 1
error: builder for '/nix/store/kl9y3avqcbm6v0brc77rm9mcfk938vzs-yabai-4.0.2.drv' failed with exit code 2;
       last 10 log lines:
       >          ^~~~~~~~~~~
       > #include <ptrauth.h>
       >          ^~~~~~~~~~~
       > 1 error generated.
       > 1 error generated.
       > 1 error generated.
       > make: *** [makefile:24: src/osax/loader_bin.c] Error 1
       > make: *** Waiting for unfinished jobs....
       > make: *** [makefile:24: src/osax/payload_bin.c] Error 1
       > make: *** [makefile:24: src/osax/mach_loader_bin.c] Error 1
       For full logs, run 'nix log /nix/store/kl9y3avqcbm6v0brc77rm9mcfk938vzs-yabai-4.0.2.drv'.
```
After looking around Apples frameworks we found the `Kernel` package from `apple_sdk_11` does indeed include the `ptrauth.h` header. But adding that framework to `buildInputs` didn't seem to help the situation, as it still wouldn't find the header.

We also tried adding the include using cflags as follows:
 ```nix
NIX_CFLAGS_COMPILE = [ "-I${Kernel}/Library/Frameworks/Kernel.framework/Headers/" ];
```
Sadly that only yielded less comprehensive and seemingly unrelated errors. I don't have the logs for those though, would you mind posting them @kira64xyz?

Figured I'd just post what we tried, maybe someone else can shed some light upon this. Or a more recent clang version just magically fixes it, one can hope :)
