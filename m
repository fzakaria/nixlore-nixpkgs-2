From: "Noah-Wagner" <Noah-Wagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: refactor to load from GitHub instead of archives
Date: Fri, 23 Jul 2021 18:18:14 +0000
Message-ID: <130958.rc675760143@nixpkgs.nixlore.dev>
In-Reply-To: <130958.rc674421286@nixpkgs.nixlore.dev>
References: <130958@nixpkgs.nixlore.dev> <130958.rc674421286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130958#discussion_r675760143
X-GitHub-Login: Noah-Wagner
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

They look like it! Moved
