From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Tue, 09 Jun 2020 13:24:43 +0000
Message-ID: <89781.rc437413712@nixpkgs.nixlore.dev>
In-Reply-To: <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
References: <89781@nixpkgs.nixlore.dev> <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781#discussion_r437413712
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -4,18 +4,58 @@ with lib;
> [...]
> +  meta.maintainers = with maintainers; [ mdlayher ];
>  
>    options.services.corerad = {
>      enable = mkEnableOption "CoreRAD IPv6 NDP RA daemon";
>  
> +    settings = mkOption {
> +      default = null;
> +      type = types.attrs;

https://github.com/NixOS/nixpkgs/pull/75584 (I intend to finish it soon and update the RFC) would contain a better type than `types.attrs`, which has problems with merging. To prevent those, you can turn off merging altogether with `type = types.uniq types.attrs`.

That PR will also contain a TOML generation function which then can be used.
