From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kcov on Darwin
Date: Thu, 15 Jun 2023 07:13:17 +0000
Message-ID: <236321.c1592489988@nixpkgs.nixlore.dev>
In-Reply-To: <236321@nixpkgs.nixlore.dev>
References: <236321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236321#issuecomment-1592489988
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a quick test and but wasn't able to immediately get it to work. 
```
$ nix-build . -A kcov.tests.works-on-c
this derivation will be built:
  /nix/store/bij9in0y7b3v55c99mzn86valkpkc4v7-works-on-c.drv
building '/nix/store/bij9in0y7b3v55c99mzn86valkpkc4v7-works-on-c.drv'...
++ cat -
++ clang a.c -o a.out
++ /nix/store/x3h6wpfdjyyi8nvwxrzspr9h7b6s4pcp-kcov-41/bin/kcov results ./a.out
kcov: error: Cannot launch process: Operation not permitted

kcov: error: Can't start/attach to /private/tmp/nix-build-works-on-c.drv-0/a.out
+ exitHandler
+ exitCode=255
+ set +e
+ '[' -n '' ']'
+ ((  255 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ return 255
```
My guess is we may not have the ability to codesign binaries in nixpkgs with the required entitlements at the moment. https://developer.apple.com/forums/thread/676028
