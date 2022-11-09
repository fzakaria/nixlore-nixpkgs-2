From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NetBox avoid usage of base dir for dynamic content, fix LDAP configuration
Date: Wed, 09 Nov 2022 07:44:11 +0000
Message-ID: <200023.rc1017541103@nixpkgs.nixlore.dev>
In-Reply-To: <200023.rc1015541746@nixpkgs.nixlore.dev>
References: <200023@nixpkgs.nixlore.dev> <200023.rc1015541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200023#discussion_r1017541103
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -139,6 +142,8 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    services.netbox.plugins = mkIf cfg.enableLdap (ps: [ ps.django-auth-ldap ]);

From my tests it does seem to merge well:
```nix
{config, lib, pkgs, ...}: {
  options.thing = lib.mkOption {
    type = with lib.types; functionTo (listOf package);
    default = ps: [];
  };

  options.thingPkgs = lib.mkOption {
    type = with lib.types; listOf package;
  };

  config.thing = lib.mkMerge [
    (ps: [ps.hello])
    (ps: [ps.htop])
  ];

  config.thingPkgs = config.thing pkgs;
}
```
`config.thingPkgs` does evaluate to `[ <<hello>> <<htop>> ]`

From my sight reading of the source of the `functionTo` type, I think it create a function that applies the argument to all definitions, and merges the the result using the element type merge function, which should be what we want.
