From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Thu, 05 Nov 2020 19:48:06 +0000
Message-ID: <102766.c722604900@nixpkgs.nixlore.dev>
In-Reply-To: <102766@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#issuecomment-722604900
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build --arg pkgs 'import ./. {}' ./lib/tests/release.nix
warning: unknown setting 'extra-sandbox-paths'
error: --- ThrownError ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix-build
[{"expected":["aarch64-darwin","aarch64-genode","aarch64-linux","aarch64-none","arm-none","armv5tel-linux","armv6l-linux","armv6l-none","armv7a-darwin","armv7a-linux","armv7l-linux","avr-none","i686-cygwin","i686-darwin","i686-freebsd","i686-genode","i686-linux","i686-netbsd","i686-none","i686-openbsd","i686-windows","js-ghcjs","mipsel-linux","msp430-none","powerpc-none","powerpc64le-linux","riscv32-linux","riscv32-none","riscv64-linux","riscv64-none","vc4-none","wasm32-wasi","wasm64-wasi","x86_64-cygwin","x86_64-darwin","x86_64-freebsd","x86_64-genode","x86_64-linux","x86_64-netbsd","x86_64-none","x86_64-openbsd","x86_64-redox","x86_64-solaris","x86_64-windows"],"name":"testall","result":["aarch64-darwin","aarch64-genode","aarch64-linux","aarch64-none","arm-none","armv5tel-linux","armv6l-linux","armv6l-none","armv7a-darwin","armv7a-linux","armv7l-linux","avr-none","i686-cygwin","i686-darwin","i686-freebsd","i686-genode","i686-linux","i686-netbsd","i686-none","i686-openbsd","i686-windows","js-ghcjs","mipsel-linux","mmix-mmixware","msp430-none","powerpc-none","powerpc64le-linux","riscv32-linux","riscv32-none","riscv64-linux","riscv64-none","vc4-none","wasm32-wasi","wasm64-wasi","x86_64-cygwin","x86_64-darwin","x86_64-freebsd","x86_64-genode","x86_64-linux","x86_64-netbsd","x86_64-none","x86_64-openbsd","x86_64-redox","x86_64-solaris","x86_64-windows"]}]
```

Passing that through `jq '.[0].result - .[0].expected'` gets me `["mmix-mmixware"]` - it means that the lib test suite doesn't expect to see the new double in the list of available doubles.
