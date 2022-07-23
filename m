From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: fix darwin build
Date: Sat, 23 Jul 2022 19:16:02 +0000
Message-ID: <178725.rc928156023@nixpkgs.nixlore.dev>
In-Reply-To: <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev> <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725#discussion_r928156023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -14,8 +14,18 @@ stdenv.mkDerivation rec {
>    buildInputs = [ zlib libpng libjpeg ]
>      ++ lib.optionals stdenv.isDarwin [ Foundation SystemConfiguration ];
>  
> +  # do not generate universal binary on Darwin
> +  # because it is not supported by Nix's clang

Could this be fixed in nix's clang?
