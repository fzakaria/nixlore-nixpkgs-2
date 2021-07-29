From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Thu, 29 Jul 2021 09:53:07 +0000
Message-ID: <131826.rc679004340@nixpkgs.nixlore.dev>
In-Reply-To: <131826.rc678925261@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev> <131826.rc678925261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#discussion_r679004340
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/scas/default.nix b/pkgs/development/tools/knightos/scas/default.nix
> @@ -12,10 +16,18 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace "TARGETS scas scdump scwrap" "TARGETS scas scdump scwrap generate_tables"
> +  '';
>    strictDeps = true;
>  
> -  nativeBuildInputs = [ cmake ];
> +  depsBuildBuild = lib.optionals isCrossCompiling [ buildPackages.knightos-scas ];
> +  nativeBuildInputs = [ asciidoc libxslt.bin cmake ];

It's needed for documentation
