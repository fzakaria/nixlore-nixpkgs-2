From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build on darwin
Date: Sun, 12 Jul 2020 03:12:41 +0000
Message-ID: <92907.rc453260541@nixpkgs.nixlore.dev>
In-Reply-To: <92907.rc453160572@nixpkgs.nixlore.dev>
References: <92907@nixpkgs.nixlore.dev> <92907.rc453160572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92907#discussion_r453260541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -54,8 +55,11 @@ stdenv.mkDerivation rec {
>      pcre2
>      zlib
>      icu
> -    systemd
> -  ];
> +  ] ++ lib.optionals stdenv.isLinux [ systemd ];
> +
> +  mesonFlags = lib.optionals stdenv.cc.isClang [ "-D_b_symbolic_functions=false" ];

That is an issue with a linker. I would assume it is not supported by Darwin linker because it does not use ELF.
