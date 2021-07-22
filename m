From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: refactor to load from GitHub instead of archives
Date: Thu, 22 Jul 2021 00:02:41 +0000
Message-ID: <130958.rc674421286@nixpkgs.nixlore.dev>
In-Reply-To: <130958.patch.33582ac414a8@nixpkgs.nixlore.dev>
References: <130958@nixpkgs.nixlore.dev> <130958.patch.33582ac414a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130958#discussion_r674421286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -19,16 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> 
>    dontPatchELF = true;
> 
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [ pkg-config autoreconfHook perl ];
>    buildInputs =
> -    [ curl gmp python3 ldns unbound openssl pcsclite ]
> +    [ curl gmp python3 ldns unbound openssl pcsclite gperf yacc flex ]

Aren't those nativeBuildInputs?
