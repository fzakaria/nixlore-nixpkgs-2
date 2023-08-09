From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: enable check phase
Date: Wed, 09 Aug 2023 00:45:56 +0000
Message-ID: <247815.rc1287814961@nixpkgs.nixlore.dev>
In-Reply-To: <247815.patch.9ed6821ef099@nixpkgs.nixlore.dev>
References: <247815@nixpkgs.nixlore.dev> <247815.patch.9ed6821ef099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247815#discussion_r1287814961
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -22,8 +23,21 @@ stdenv.mkDerivation rec {
> [...]
> +    pkg-config
> +    libtool
> +  ];
> +  buildInputs = [
> +    libtermkey
> +    unibilium
> +  ];
> +  checkInputs = [ perl ];

It should be `nativeCheckInputs`
