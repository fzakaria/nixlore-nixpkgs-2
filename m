From: "alcarithemad" <alcarithemad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono fails to build on aarch64-darwin
Date: Thu, 27 Jan 2022 18:39:32 +0000
Message-ID: <151720.c1023529429@nixpkgs.nixlore.dev>
In-Reply-To: <151720@nixpkgs.nixlore.dev>
References: <151720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151720#issuecomment-1023529429
X-GitHub-Login: alcarithemad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried poked at this in nix-shell for a bit and it looks like the bootstrap compiler in `monolite-macos` segfaults on aarch64. I tried installing the current stable Mono binary release* and telling the build to bootstrap from that, and it gets further but eventually segfaults here:

```
$ make V=1 EXTERNAL_RUNTIME=/Library/Frameworks/Mono.framework/Commands/mono EXTERNAL_MCS=/Library/Frameworks/Mono.framework/Commands/mcs
...
make[7]: Leaving directory '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/mcs/class/Facades'
make all-local
make[6]: Leaving directory '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/mcs/class'
make[6]: Entering directory '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/mcs/class/aot-compiler'
make all-local
make[7]: Entering directory '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/mcs/class/aot-compiler'
MONO_PATH='./../../class/lib/build-macos/' > build-macos_aot.log 2>&1 /Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/runtime/mono-wrapper --aot=bind-to-runtime-version --debug ./../../class/lib/build-macos//mscorlib.dll || (cat build-macos_aot.log; exit 1)
/bin/sh: line 1: 35347 Segmentation fault: 11  MONO_PATH='./../../class/lib/build-macos/' /Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/runtime/mono-wrapper --aot=bind-to-runtime-version --debug ./../../class/lib/build-macos//mscorlib.dll > build-macos_aot.log 2>&1
make[7]: *** [Makefile:61: ../../class/lib/build-macos//mscorlib.dll.dylib] Error 1
make[7]: Leaving directory '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/mcs/class/aot-compiler'
```

The mono-wrapper itself will run and spit out mono's help text, but I'm not sure where to go from here in debugging the issue.

* release 6.12.0.122, which despite coming in a pkg labeled `universal` contains only an x86-64 mono binary, which seems to fail the definition of any iteration of Apple's "universal" releases (some other files in the release are fat binaries with 32 bit code).
