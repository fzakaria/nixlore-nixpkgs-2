From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos: reduce build time dependency graph
Date: Wed, 17 Feb 2021 08:47:27 +0000
Message-ID: <113378.rc577424385@nixpkgs.nixlore.dev>
In-Reply-To: <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
References: <113378@nixpkgs.nixlore.dev> <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113378#discussion_r577424385
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/kpack/default.nix b/pkgs/development/tools/knightos/kpack/default.nix
> @@ -12,9 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1l6bm2j45946i80qgwhrixg9sckazwb5x4051s76d3mapq9bara8";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> -
> -  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];
> +  nativeBuildInputs = [ cmake asciidoc libxslt.bin ];

when you fix buildInputs vs nativeBuildInputs it probably deserves strictDeps = true, to avoid potential regressions.
