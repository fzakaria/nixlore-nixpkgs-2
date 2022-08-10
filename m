From: "rafaelcgs10" <rafaelcgs10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyfin{-web}: 10.8.1 -> 10.8.3
Date: Wed, 10 Aug 2022 15:53:56 +0000
Message-ID: <184626.c1210904429@nixpkgs.nixlore.dev>
In-Reply-To: <184626@nixpkgs.nixlore.dev>
References: <184626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184626#issuecomment-1210904429
X-GitHub-Login: rafaelcgs10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to build this on my raspberry-pi 4 (2GB) gives me the following:
>
> ```
> patching sources
> updateAutotoolsGnuConfigScriptsPhase
> configuring
> no configure script, doing nothing
> building
> 
> > jellyfin-web@10.8.3 build:production
> > webpack --config webpack.prod.js
> 
> Browserslist: caniuse-lite is outdated. Please run:
> npx browserslist@latest --update-db
> 
> Why you should do it regularly:
> https://github.com/browserslist/browserslist#browsers-data-updating
> 
> <--- Last few GCs --->
> 
> [43:0x23dbbd0]   279778 ms: Scavenge 903.9 (937.5) -> 903.6 (941.5) MB, 37.2 / 0.0 ms  (average mu = 0.581, current mu = 0.642) allocation failure
> [43:0x23dbbd0]   279959 ms: Scavenge 906.9 (941.5) -> 906.0 (941.5) MB, 22.0 / 0.0 ms  (average mu = 0.581, current mu = 0.642) allocation failure
> [43:0x23dbbd0]   279998 ms: Scavenge 907.7 (941.5) -> 906.9 (949.5) MB, 19.3 / 0.0 ms  (average mu = 0.581, current mu = 0.642) allocation failure
> 
> 
> <--- JS stacktrace --->
> 
> FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
>  1: 0xa88554 node::Abort() [webpack]
>  2: 0x99bce8 void node::FPrintF<>(_IO_FILE*, char const*) [webpack]
>  3: 0xc60528 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, bool) [webpack]
>  4: 0xc606d4 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, bool) [webpack]
>  5: 0xe0e2c0 v8::internal::Heap::EnsureFromSpaceIsCommitted() [webpack]
>  6: 0xe23304  [webpack]
>  7: 0xe251e4 v8::internal::Heap::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [webpack]
>  8: 0xe25288 v8::internal::Heap::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [webpack]
>  9: 0xdeac94 v8::internal::Factory::NewFillerObject(int, bool, v8::internal::AllocationType, v8::internal::AllocationOrigin) [webpack]
> 10: 0x1152704 v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [webpack]
> 11: 0x14ee58c  [webpack]
> /nix/store/zdi63kq7bkqjs5rbsrwwhfhgb8x69fcy-stdenv-linux/setup: line 1393:    32 Aborted                 (core dumped) npm run build:production
> builder for '/nix/store/vxchhaf5draxxigf0lxfjz7si7cgb789-jellyfin-web-10.8.3.drv' failed with exit code 134
> cannot build derivation '/nix/store/p5q1l1drg73qi6ycbq0ysz2wc4ksmbkn-jellyfin-10.8.3.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/als47hvzqz51dflwlhvvfh8in6mb5r3k-unit-jellyfin.service.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/jk2yb9183c3f13q1rzmf20wf9rjsip6j-system-units.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/p5h45s6lb90n00kc4b54ngvh4pkz51cr-etc.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/5m80ivy5f627ynsl27v5yjgvm0hq5png-nixos-system-raspberry-pi-4-21.05.4730.046ee4af7a9.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/5m80ivy5f627ynsl27v5yjgvm0hq5png-nixos-system-raspberry-pi-4-21.05.4730.046ee4af7a9.drv' failed
> ```
>
> The board had enough free swap, so doesn't look like a hardware limitation.

` export NODE_OPTIONS=--max_old_space_size=4096`in the buildPhase of jellyfin-web solves the problem.
