From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valgrind: disable on darwin
Date: Fri, 23 Oct 2020 13:44:47 +0000
Message-ID: <101442.rc510893926@nixpkgs.nixlore.dev>
In-Reply-To: <101442.rc510891635@nixpkgs.nixlore.dev>
References: <101442@nixpkgs.nixlore.dev> <101442.rc510891635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101442#discussion_r510893926
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      lzip
>      pkgconfig
>      python3
> -    valgrind
> +    (stdenv.lib.optionalString (!stdenv.isDarwin) valgrind)
>      libxslt
>    ];

That is what I did [first](https://github.com/NixOS/nixpkgs/compare/2c28ff2f00730b8f9a3c1547ad9830287de57191..c635f8f156886ca712ec89c431a50ee9bdea4bda) but it causes unnecessary rebuilds on linux.
