From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sat, 06 Nov 2021 11:57:27 +0000
Message-ID: <116274.rc744117206@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r744117206
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -36,12 +50,22 @@ stdenv.mkDerivation rec {
> [...]
>      "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
> -  ] ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
> -  ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];
> +  ] ++ lib.optionals withPrefix [ "PROG_PREFIX=${prefix}" ]
> +  ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ]
> +  ++ lib.optionals (!withDocs) [ "build-coreutils" "build-pkgs" ];
> +
> +  # https://github.com/uutils/coreutils/pull/2490

this was merged as well
