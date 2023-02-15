From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 22:13:27 +0000
Message-ID: <194099.c1432115719@nixpkgs.nixlore.dev>
In-Reply-To: <194099@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#issuecomment-1432115719
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `default.nix` looks great!

When merged to `master` the build fails for me as:
```
$ nix build --no-link github:NixOS/nixpkgs/pull/194099/merge#tigerbeetle -L
tigerbeetle> unpacking sources
tigerbeetle> unpacking source archive /nix/store/3nsdc1jri7nz8r6af0v8lipywlc5f0nk-source
tigerbeetle> source root is source
tigerbeetle> patching sources
tigerbeetle> configuring
tigerbeetle> no configure script, doing nothing
tigerbeetle> building
tigerbeetle> LLVM Emit Object... Semantic Analysis [1751] Semantic Analysis [1819] dirname... Semantic Analysis [2046] ensureTotalCapacity... Semantic Analysis [2196] btver1... Semantic Analysis [2252] nextLevel..
. Semantic Analysis [2570] avrxmega3... Semantic Analysis [2768] cortex_a53... Semantic Analysis [2969] lenAsc... Semantic Analysis [3089] usize_bits... Semantic Analysis [3187] allocatedSlice... Semantic Analysis
 [3234] Semantic Analysis [3258] growIfNeeded... Semantic Analysis [3315] keywords... LLVM Emit Object... LLVM Emit Object... Semantic Analysis [3350] /build/source/src/lsm/table.zig:97:19: error: declaration 'usa
ge' shadows function parameter from outer scope
tigerbeetle>         pub const usage = usage;
tigerbeetle>                   ^~~~~
tigerbeetle> /build/source/src/lsm/table.zig:84:14: note: previous declaration here
tigerbeetle>     comptime usage: TableUsage,
tigerbeetle>              ^~~~~
tigerbeetle> /build/source/src/lsm/table.zig:1029:9: error: pointless discard of local constant
tigerbeetle>     _ = Table;
tigerbeetle>         ^~~~~
```
It seems to be incompatible with most recent `zig-0.10` release. If I try to pin to `zig-0.9` it does work:
```
$ nix build --no-link --impure --expr 'with import (builtins.getFlake "github:NixOS/nixpkgs/pull/194099/merge") {}; tigerbeetle.override { zig = zig_0_9; }'
<ok!>
```
You can fix is by changing `zig` to `zig_0_9` in your current `default.nix`. Even better would be to follow up upstream to port to latest `zig` if it's easy.
