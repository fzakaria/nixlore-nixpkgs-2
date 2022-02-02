From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Wed, 02 Feb 2022 14:01:57 +0000
Message-ID: <156565.rc797635962@nixpkgs.nixlore.dev>
In-Reply-To: <156565.rc797520558@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.rc797520558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r797635962
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +, enableQt ? true
> +}:
> +
> +let
> +  version = "4.1.5";
> +
> +  libsecp256k1_name =
> +    if stdenv.isLinux then "libsecp256k1.so.0"

Electrum-LTC seems to be using the same hack: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/electrum/ltc.nix#L25-L28
