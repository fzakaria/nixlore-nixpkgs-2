From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Tue, 20 Dec 2022 10:32:24 +0000
Message-ID: <202856.rc1053162110@nixpkgs.nixlore.dev>
In-Reply-To: <202856.rc1052444823@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev> <202856.rc1052444823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#discussion_r1053162110
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
> @@ -141,13 +141,13 @@ stdenv.mkDerivation rec {
>      # Contains the wrong perl shebang when cross compiling,
>      # since it is not used for anything we can deleted as well.
>      rm src/regexp/syntax/make_perl_groups.pl
> -  '' + (if (stdenv.buildPlatform != stdenv.hostPlatform) then ''
> +  '' + (if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then ''

No, it is not about being able to execute the resulting binaries. The problem is that when the go bootstrap tooling _thinks_ it's cross-compiling, it will put the result into a subdirectory /$target/, and we have to unwrap that layer of output directories.

When you currently build `pkgsCross.musl64.go`, it fails because our check says it is cross-compiling (because of libc mismatch) but the go bootstrap toolchain does not produce the layered output directory structure.
