From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 02:53:28 +0000
Message-ID: <133202.c894918790@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-894918790
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

two more minor comments
Perhaps add in the generate.sh the two following things
- `This script is meant to be run in the current directory`. You can also play with `$0` if you like, but I don't think it's worth it here.
- `This script will not run on `darwin`. I get the following error, it seems to be due to something in nixpkgs 18.03
```
error: builder for '/nix/store/78fa13id79zx0kc1dcj6fqvqr5676lw2-pinpointDependencies.js.drv' failed due to signal 6 (Abort trap: 6);
       last 3 log lines:
       > dyld: Library not loaded: /usr/lib/system/libsystem_network.dylib
       >   Referenced from: /nix/store/46qj01lcjz48wb4hc7mvn3mhb3syda7h-Libsystem-osx-10.11.6/lib/libSystem.B.dylib
       >   Reason: image not found
       For full logs, run 'nix log /nix/store/78fa13id79zx0kc1dcj6fqvqr5676lw2-pinpointDependencies.js.drv'.
error: 1 dependencies of derivation '/nix/store/vipcl302bzd4g1ml9xrgyqx1jnspki26-node-bower2nix-3.2.0.drv' failed to build
error: error: build of '/nix/store/sx770ma2l7wj45prnyfbn04snw6zf0wm-stdenv-darwin.drv', '/nix/store/vipcl
```
