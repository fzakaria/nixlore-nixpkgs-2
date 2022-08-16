From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Tue, 16 Aug 2022 09:43:43 +0000
Message-ID: <186564.rc946557228@nixpkgs.nixlore.dev>
In-Reply-To: <186564.rc945694400@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.rc945694400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r946557228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,12 @@
> [...]
>  stdenv.mkDerivation ( rec {
>    inherit pname version buildInputs;
>    src = fetchurl {
>      url = "mirror://sourceforge/cdemu/${pname}-${version}.tar.xz";
>      sha256 = pkgSha256;
>    };
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ pkg-config cmake ];

Not sure if that is nicer or not
