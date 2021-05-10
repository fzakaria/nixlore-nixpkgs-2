From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Mon, 10 May 2021 11:08:42 +0000
Message-ID: <91748.c836562555@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-836562555
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within this shell, what are your `clang` and `ld` versions? Mine:
```
[nix-shell:~]$ clang -v
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-apple-darwin20.4.0
Thread model: posix
InstalledDir: /nix/store/7zf6wyn1wmfja7bmppb0k5vy2fq826pl-clang-7.1.0/bin

[nix-shell:~]$ ld -v
@(#)PROGRAM:ld  PROJECT:ld64-530
BUILD 19:07:38 Apr 14 2021
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/3ndhndpas5zaxpa63gldf2xgcd2skd3y-libc++-7.1.0/lib
	/nix/store/9jji3hp9zj08v9zlslssihzlmlb6klhq-libc++abi-7.1.0/lib
	/nix/store/9dhwd2ibnz2gjhly1gqy58hdllxrfq2m-compiler-rt-7.1.0/lib
	/nix/store/3ndhndpas5zaxpa63gldf2xgcd2skd3y-libc++-7.1.0/lib
	/nix/store/9jji3hp9zj08v9zlslssihzlmlb6klhq-libc++abi-7.1.0/lib
	/nix/store/9dhwd2ibnz2gjhly1gqy58hdllxrfq2m-compiler-rt-7.1.0/lib
	/nix/store/wd30p2pq4lci8fk9fqldkgk1hgmwpapj-Libsystem-1238.60.2/lib
Framework search paths:
ld: no object files specified
```

If yours are significantly older, it’s possible that the Nixpkgs 20.09 is simply too old for proper Big Sur support in the compiler toolchain.
