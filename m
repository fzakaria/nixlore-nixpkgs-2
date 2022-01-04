From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 08:49:54 +0000
Message-ID: <153441.rc777911921@nixpkgs.nixlore.dev>
In-Reply-To: <153441.rc777865383@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev> <153441.rc777865383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#discussion_r777911921
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -15,8 +15,17 @@ stdenv.mkDerivation rec {
> [...]
> -    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
> +    ${if stdenv.isDarwin then ''
> +    # use the system clang, and break the sandbox here. Why? We will use this library to inject
> +    # into dyld.  We don't know on which macOS we are running, and while we might know on which
> +    # architecture we are running, it's just easer to create a fat library that contains all
> +    # possible architecture slices.  Our llvmPackages clang is not multi-target, hence the system
> +    # clang.  :'(
> +    /usr/bin/clang -arch x86_64 -arch arm64 -arch arm64e \

If I'm not mistaken, that's only true for Apple Clang which is impure and not installed on Hydra.
