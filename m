From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: fix build with clang 16
Date: Sat, 15 Jul 2023 06:51:03 +0000
Message-ID: <243558.c1636690962@nixpkgs.nixlore.dev>
In-Reply-To: <243558@nixpkgs.nixlore.dev>
References: <243558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243558#issuecomment-1636690962
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM based on observing the code and some fiddling around locally. I unfortunately can't test this end-to-end on my aarch64-darwin machine, because the libredirect that I build doesn't work (either on master or staging-next), perhaps because I'm on Ventura. If you're curious, the error is:

```
ld: warning: object file /private/tmp/nix-build-libredirect-0.drv-0/libredirect-a669ca/libredirect-arm64e.o was built with an incompatible arm64e ABI compiler
installing
install: creating directory '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0'
install: creating directory '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0/lib'
'libredirect.dylib' -> '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0/lib/libredirect.dylib'
post-installation fixup
checking for references to /private/tmp/nix-build-libredirect-0.drv-0/ in /nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0...
patching script interpreter paths in /nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0
checking for references to /private/tmp/nix-build-libredirect-0.drv-0/ in /nix/store/sjwwfashb117ja91b5y7b96amb0dnjb6-libredirect-0-hook...
patching script interpreter paths in /nix/store/sjwwfashb117ja91b5y7b96amb0dnjb6-libredirect-0-hook
running install tests
dyld[21261]: terminating because inserted dylib '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0/lib/libredirect.dylib' could not be loaded: tried: '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0/lib/libredirect.dylib' (fat file, but missing compatible architecture (have 'x86_64,arm64,arm64e', need ''))
dyld[21261]: tried: '/nix/store/i581add8b5bpq77xh7fggasahsv0a546-libredirect-0/lib/libredirect.dylib' (fat file, but missing compatible architecture (have 'x86_64,arm64,arm64e', need ''))
Assertion failed: (system(TESTPATH) == 0), function test_system, file test.c, line 41.
/nix/store/rjbx6izmqnczdb457glllns8asdal4kn-stdenv-darwin/setup: line 1610: 21258 Abort trap: 6           ( source "$hook/nix-support/setup-hook"; NIX_REDIRECTS="/foo/bar/test=/nix/store/n2qigpad2qj3fqnjq86ldlwzjy5fcy0i-coreutils-9.3/bin/true:/bar/baz=$(mktemp -d)" ./test )
```
