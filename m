From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 13:03:31 +0000
Message-ID: <94610.rc471110619@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471063752@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471063752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471110619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -77,58 +135,101 @@ in
>          example = [ "ldaps:///" ];
>        };
>  
> +      settings = mkOption {
> +        type = ldapAttrsType;
> +        description = "Configuration for OpenLDAP, in OLC format";

Does OLC also solve the order of acls in my ldap configuration? https://github.com/Mic92/dotfiles/blob/master/nixos/eve/modules/openldap/default.nix#L20
