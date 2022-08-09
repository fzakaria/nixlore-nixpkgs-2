From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Tue, 09 Aug 2022 08:22:07 +0000
Message-ID: <181485.c1209068948@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#issuecomment-1209068948
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing breakage when using an alternate clang, because for example libcxxabi v13 now links against libcxxabi v11:
```
otool -L /nix/store/wk6crafpdldhpn0vlvm6gz31f93f6ds6-libcxxabi-13.0.1/lib/libc++abi.1.dylib
/nix/store/wk6crafpdldhpn0vlvm6gz31f93f6ds6-libcxxabi-13.0.1/lib/libc++abi.1.dylib:
	/nix/store/wk6crafpdldhpn0vlvm6gz31f93f6ds6-libcxxabi-13.0.1/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
	/nix/store/chgdwkvgghfr6jn0392l1sc9xyx2mca5-libcxxabi-11.1.0/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
```
This is causing `ld` (from cctools) to hang for a while then assert:
```
0  0x1030a551c  __assert_rtn + 120
1  0x102f16cf8  ld::tool::InputFiles::findDylib(char const*, ld::dylib::File const*, bool) + 1160
2  0x102ff086c  generic::dylib::File<x86>::processIndirectLibraries(ld::dylib::File::DylibHandler*, bool) + 104
3  0x102f18514  ld::tool::InputFiles::createIndirectDylibs() + 696
4  0x102f1956c  ld::tool::InputFiles::forEachInitialAtom(ld::File::AtomHandler&, ld::Internal&) + 232
5  0x102fd22e8  ld::tool::Resolver::resolve() + 164
6  0x102f221e8  main + 828
A linker snapshot was created at:
        /tmp/BugpointPasses.dylib-2022-07-04-101821.ld-snapshot
ld: Assertion failed: (counter() < 0xffff), function nextCounter, file ./ld.hpp, line 314.	
```
When adding the `-t` flag, it shows it's stuck in an infinite loop parsing `/nix/store/wk6crafpdldhpn0vlvm6gz31f93f6ds6-libcxxabi-13.0.1/lib/libc++abi.1.dylib` over and over again. (This is `InputFiles::createIndirectDylibs`, where `_allDylibs` keeps being extended, so the while-loop never terminates.)

I couldn't checkout and fetch `b060076^` without rebuilding stdenv, so I checked against the `release-22.05` branch, and confirmed it doesn't show the issue in `otool -L` output.

I used `install_name_tool` to temporarily hack both references to point to v13, and that fixed the linker invocation I was testing with. I'm not sure if we can find an easy way to exclude libcxxabi from this wrapper option, but a fixup like that is also an option, if a little ugly.
