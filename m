From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgbds: 0.4.2 -> 0.5.1
Date: Sat, 07 Aug 2021 19:48:07 +0000
Message-ID: <132928.c894699569@nixpkgs.nixlore.dev>
In-Reply-To: <132928@nixpkgs.nixlore.dev>
References: <132928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132928#issuecomment-894699569
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 10.15:

```
builder for '/nix/store/lb40f7qys8d0909ig60rzpq71pmnf3b4-rgbds-0.5.1.drv' failed with exit code 2; last 10 log lines:
  ld: warning: ignoring file src/hashmap.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x90 0x1B 0x00 0x00 )
  ld: warning: ignoring file src/linkdefs.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x64 0x09 0x00 0x00 )
  ld: warning: ignoring file src/opmath.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x68 0x0D 0x00 0x00 )
  ld: warning: ignoring file /private/tmp/nix-build-rgbds-0.5.1.drv-0/version-0dd1e3.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x64 0x08 0x00 0x00 )
  Undefined symbols for architecture x86_64:
    "_main", referenced from:
       implicit entry/start for main executable
  ld: symbol(s) not found for architecture x86_64
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make: *** [Makefile:109: rgbasm] Error 1
```
