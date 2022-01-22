From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: replace extraConfig with settings option
Date: Sat, 22 Jan 2022 08:57:23 +0000
Message-ID: <156111.rc790121299@nixpkgs.nixlore.dev>
In-Reply-To: <156111.patch.f47e589de53c@nixpkgs.nixlore.dev>
References: <156111@nixpkgs.nixlore.dev> <156111.patch.f47e589de53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156111#discussion_r790121299
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -4,15 +4,24 @@ with lib;
> [...]
>      services.powerdns = {
>        enable = mkEnableOption "PowerDNS domain name server";
>  
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "launch=bind";
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool int str ]);

The type is bit more complex than this: there are options accepting a list of values, for example.
You should be able to reuse the [functions](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pdns-recursor.nix#L8) I've defined for pdns-recursor, which seems to be using the same syntax. We could move them to a common file and import them in both modules.
