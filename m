From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:51:56 +0000
Message-ID: <174634.rc913246309@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.f7d4fbd94a13@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.f7d4fbd94a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913246309
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -1,21 +1,19 @@
> [...]
> -    substituteInPlace config --replace /bin/bash ${stdenv.shell}
> -    mkdir -p $out
> -    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath ${libX11}/lib"
> -  '';
> -  meta = {
> +
> +  nativeBuildInputs = [ pkg-config cmake ];
> +  buildInputs = [ libX11 libXtst qtbase qttools qtx11extras ];

Most probably `qttools` should be in `nativeBuildInputs`.
