From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: use pkgs.formats.toml to generate TOML configuration
Date: Tue, 29 Dec 2020 21:56:42 +0000
Message-ID: <107900.rc549863163@nixpkgs.nixlore.dev>
In-Reply-To: <107900.patch.071c02a4b226@nixpkgs.nixlore.dev>
References: <107900@nixpkgs.nixlore.dev> <107900.patch.071c02a4b226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107900#discussion_r549863163
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -19,7 +13,7 @@ in {
>      enable = mkEnableOption "CoreRAD IPv6 NDP RA daemon";
>  
>      settings = mkOption {
> -      type = types.uniq types.attrs;
> +      type = types.uniq settingsFormat.type;

`uniq` no longer needed, since this new type doesn't have weird merging behavior like `types.attrs` :)
