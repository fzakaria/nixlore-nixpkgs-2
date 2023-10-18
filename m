From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-tm-m30ii: init at 3.0.0.0
Date: Wed, 18 Oct 2023 20:56:07 +0000
Message-ID: <241780.rc1364525641@nixpkgs.nixlore.dev>
In-Reply-To: <241780.patch.d78604229718@nixpkgs.nixlore.dev>
References: <241780@nixpkgs.nixlore.dev> <241780.patch.d78604229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241780#discussion_r1364525641
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-tm-m30ii/default.nix b/pkgs/misc/drivers/epson-tm-m30ii/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDescription = ''
> +      Epson thermal printer driver for the TM-m30ii printer for Linux
> +      and the corresponding PPD files.
> +
> +      To use the driver adjust your configuration.nix file:
> +        services.printing = {
> +          enable = true;
> +          drivers = [ pkgs.${pname} ];

This line causes an evaluation error in ofborg. I think it'd be better to simply write:

> This package could be used in `services.printing.drivers`.
