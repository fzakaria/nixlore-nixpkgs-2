From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: replace extraConfig with settings option
Date: Tue, 01 Mar 2022 00:53:59 +0000
Message-ID: <156111.rc816366776@nixpkgs.nixlore.dev>
In-Reply-To: <156111.rc790121299@nixpkgs.nixlore.dev>
References: <156111@nixpkgs.nixlore.dev> <156111.rc790121299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156111#discussion_r816366776
X-GitHub-Login: infinisil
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

I think unless we have a clear specification or some indication that two programs use the same format, we shouldn't abstract this. In this case it seems to be simple enough that we can just define the formats inline in the modules themselves. I guess we could add a `types.oneOrMore` at some point though. Fyi I think this should maybe rather be `oneOrMore = type: coercedTo type singleton (listOf type)`, so that merging works between single and multiple elements.
