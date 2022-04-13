From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: systemd: initrd: add support for luks
Date: Wed, 13 Apr 2022 20:38:34 +0000
Message-ID: <167231.rc849880267@nixpkgs.nixlore.dev>
In-Reply-To: <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev> <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231#discussion_r849880267
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-systemd-luks.nix b/nixos/modules/system/boot/initrd-systemd-luks.nix
> @@ -0,0 +1,50 @@
> [...]
> +in
> +{
> +  config = {
> +    boot.initrd.availableKernelModules =
> +      [ "dm_mod" "dm_crypt" "cryptd" "input_leds" ]
> +      ++ config.boot.initrd.luks.cryptoModules ++ [
> +        "ecb"
> +      ];

Why not include this in the list literal you already have? Is there some ordering guarantee here?

If so, a comment would be nice.
