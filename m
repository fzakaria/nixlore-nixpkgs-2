From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 14:22:28 +0000
Message-ID: <122806.c840595437@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-840595437
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with Haskell, nor am I a big Nix contributor, but my 2 cents:

I don't think this can be automated, unless upstream lists this somewhere in package metadata. But I don't see anything on hackage or in the cabal files of these packages. So pushing this to drive-by contributions (and efforts like ZHF) is probably the right solution for now.

What could help longer term is more automated nixpkgs-review of PRs on Darwin machines, like @r-rmcgibbo currently does for x86_64-linux and aarch64-linux. (Though that sort of review is currently not a requirement for merging.)

Right now, listing the two Darwin platforms in the existing `unsupported-platforms` is sufficient as a stop-gap to satisfy Hydra. But technically the list of 'non-Linux' is a lot longer:

```
nix-repl> lib.filter (x: !(lib.hasSuffix "-linux" x)) lib.platforms.all
[ "i686-cygwin" "x86_64-cygwin" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" "i686-freebsd" "x86_64-freebsd" "aarch64-genode" "i686-genode" "x86_64-genode" "x86_64-solaris" "js-ghcjs" "mmix-mmixware" "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" "aarch64-none" "arm-none" "armv6l-none" "avr-none" "i686-none" "msp430-none" "or1k-none" "powerpc-none" "riscv32-none" "riscv64-none" "vc4-none" "x86_64-none" "i686-openbsd" "x86_64-openbsd" "x86_64-redox" "wasm64-wasi" "wasm32-wasi" "x86_64-windows" "i686-windows" ]
```

I think a long-term solution should at least:
 - incorporate `lib.platforms`, for better matching, and because distribution-nixpkgs is prone to be out of sync. (`allKnownPlatforms` is very limited)
 - Allow matching the opposite direction (ie. `supported-platforms`), which is the convention for Nixpkgs in general (`meta.platforms = lib.platforms.linux;`)
 - Allow combining sets (`linux ++ darwin`)
