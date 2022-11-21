From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 21 Nov 2022 12:48:24 +0000
Message-ID: <198470.rc1027996379@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1027996379
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -414,6 +415,16 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>          }
> +        # This provides a legacy OpenSSL PHP extension
> +        # For situations where OpenSSL 3 do not support a set of features
> +        # without a specific openssl.cnf file
> +        {
> +          name = "openssl-legacy";
> +          extName = "openssl";
> +          buildInputs = [ openssl_1_1 ];

With #202126, this can probably be replaced with `openssl_legacy`. Doesn't make a big difference, but might be useful, depending on how long we need to keep this around.
