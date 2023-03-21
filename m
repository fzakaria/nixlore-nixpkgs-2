From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: add darwin.Security build input
Date: Tue, 21 Mar 2023 10:01:47 +0000
Message-ID: <222243.c1477557127@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243#issuecomment-1477557127
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried building the downstream packages. It looks like Security is not passed down by default. `cbor` fails at linking, `tempfile` fails at `#include <Security/SecRandom.h>`, `vmath` fails at linking, etc. But also, Security as a dependency in the source is not being passed on to everything - many packages build just fine.

Without propagating:
```
10 packages failed to build:
nimPackages.bumpy nimPackages.cbor nimPackages.eris nimPackages.pixie nimPackages.rocksdb nimPackages.spry nimPackages.tempfile nimPackages.vmath nitter tridactyl-native

36 packages built: ...
```
With propagating - exactly the same.

Adding `Security` to `cbor` explicitly allows it to build.

So if I understand it correctly, only packages which use that library will need to add the framework explicitly, just like (for example) Rust packages. I hope @ehmry can confirm one way or another from this test...
