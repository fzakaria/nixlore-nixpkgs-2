From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Wed, 10 Feb 2021 01:59:27 +0000
Message-ID: <112493.rc573386701@nixpkgs.nixlore.dev>
In-Reply-To: <112493.rc573043583@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.rc573043583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r573386701
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -38,88 +59,78 @@ in {
> [...]
> +      ++ optional cfg.hsphfpd.enable pkgs.hsphfpd;
> +    systemd.packages = [ package ];
>  
>      systemd.services = {
> -      bluetooth = {
> +      bluetooth =
> +        let
> +          # `man bluetoothd` will refer to main.conf in the nix store but bluez will in fact load the configuration file at /etc/bluetooth/main.conf so force it here to avoid any ambiguity and things suddenly breaking if/when the bluez derivation is changed.

I'd basically stopped doing any manual formatting after starting with `nixpkgs-fmt` but it looks like comment handling could be improved.

2 x `(fill-paragraph)`'s later and here were are.

Thanks for catching thing (and the review in general)! Fixed.
