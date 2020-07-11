From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build on darwin
Date: Sat, 11 Jul 2020 05:38:33 +0000
Message-ID: <92907.rc453159086@nixpkgs.nixlore.dev>
In-Reply-To: <92907.patch.eb48146a6273@nixpkgs.nixlore.dev>
References: <92907@nixpkgs.nixlore.dev> <92907.patch.eb48146a6273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92907#discussion_r453159086
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -54,8 +55,11 @@ stdenv.mkDerivation rec {
> [...]
>      icu
> -    systemd
> -  ];
> +  ] ++ lib.optionals stdenv.isLinux [ systemd ];
> +
> +  mesonFlags = lib.optionals stdenv.cc.isClang [ "-D_b_symbolic_functions=false" ];
> +
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";

What error does this fix?
