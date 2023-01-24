From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: use libcxxrt on FreeBSD
Date: Tue, 24 Jan 2023 18:08:20 +0000
Message-ID: <211230.rc1085705385@nixpkgs.nixlore.dev>
In-Reply-To: <211230.patch.1d20fb63f225@nixpkgs.nixlore.dev>
References: <211230@nixpkgs.nixlore.dev> <211230.patch.1d20fb63f225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211230#discussion_r1085705385
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -371,11 +371,11 @@ stdenv.mkDerivation {
> [...]
>      ''
> -    + optionalString (libcxx.isLLVM or false) (''
> +    + optionalString (libcxx.isLLVM or false) ''
>        echo "-isystem ${lib.getDev libcxx}/include/c++/v1" >> $out/nix-support/libcxx-cxxflags
>        echo "-stdlib=libc++" >> $out/nix-support/libcxx-ldflags
> -      echo "-lc++abi" >> $out/nix-support/libcxx-ldflags
> -    '')
> +      echo "-l${{ libcxxabi = "c++abi"; libcxxrt = "cxxrt"; }.${libcxx.cxxabi}}" >> $out/nix-support/libcxx-ldflags

```suggestion
      echo "-l${libcxx.cxxabiLib.libName}" >> $out/nix-support/libcxx-ldflags
```
Can we do something like that?
