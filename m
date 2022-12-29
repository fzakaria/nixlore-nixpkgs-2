From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: remove download of data files
Date: Thu, 29 Dec 2022 16:54:44 +0000
Message-ID: <208180.rc1059057808@nixpkgs.nixlore.dev>
In-Reply-To: <208180.patch.0322654e173c@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev> <208180.patch.0322654e173c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180#discussion_r1059057808
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
> @@ -1,27 +1,26 @@
> [...]
> +    name = "WC2BTDP01.iso";
> +    sha256 = "0wc4wqb9afxykah8lq1jw0sl564j5gs1shrr67cflfsaiscr4qxm";
>    };
>  
>    data = runCommand "warcraft2" {
> -    buildInputs = [ unzip bchunk p7zip ];
> +    buildInputs = [ p7zip ];
>      meta.license = lib.licenses.unfree;

This leaves a dependency on `export NIXPKGS_ALLOW_UNFREE=1` (or `nixpkgs.config.allowUnfree`). I suspect the original issue want's to avoid needing to set either (as wargus itself is free).
