From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: replace extraConfig with settings option
Date: Sun, 23 Jan 2022 19:37:30 +0000
Message-ID: <156111.rc790321081@nixpkgs.nixlore.dev>
In-Reply-To: <156111.rc790121299@nixpkgs.nixlore.dev>
References: <156111@nixpkgs.nixlore.dev> <156111.rc790121299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156111#discussion_r790321081
X-GitHub-Login: aanderse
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

ping @Infinisil - there are several pieces of `powerdns` related software that all uses the same configuration format. This format is different enough from existing formats (`ini`) that it doesn't quite match anything we have. Should I add a new `pkgs.formats.pdns` format, or abstract this somewhere else?

Thanks!
