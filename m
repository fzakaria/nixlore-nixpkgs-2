From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 02:34:59 +0000
Message-ID: <190129.rc965448506@nixpkgs.nixlore.dev>
In-Reply-To: <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965448506
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -36,6 +39,16 @@ let
> [...]
> +    stdenv.cc.cc
> +    zlib
> +    curl
> +    icu
> +    libunwind
> +    libuuid
> +    openssl
> +  ] ++ lib.optional stdenv.isLinux lttng-ust_2_12);

Can't `rpath` below be replaced by this?
Or take advantage of `rec` and use `rpath` directly instead of `binary-rpath`
