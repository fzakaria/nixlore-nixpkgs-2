From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiger: fix cross
Date: Sun, 26 Feb 2023 18:46:49 +0000
Message-ID: <218481.rc1118133530@nixpkgs.nixlore.dev>
In-Reply-To: <218481.rc1118133178@nixpkgs.nixlore.dev>
References: <218481@nixpkgs.nixlore.dev> <218481.rc1118133178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218481#discussion_r1118133530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiger/default.nix b/pkgs/development/libraries/libtiger/default.nix
> @@ -9,7 +11,15 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> +  patches = [
> +    ./pkg-config.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace configure.ac --replace "-Werror" "-Wno-error"
> +  '';

It would not, because this flag needs to be passed to automake, not the C compiler.
