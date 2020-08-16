From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 09:56:18 +0000
Message-ID: <94610.rc471091810@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471063752@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471063752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471091810
X-GitHub-Login: kwohlfahrt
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

My other motivation was that it's more structured, for example any overlays (e.g. replication) that apply to a database are children of that database's configuration, while in the `.conf` file format everything must be specified in order. This makes mapping structured settings to OLC easier than to `.conf`. My direct motivation was that I need to run more than one database, which I can't do currently without resorting to `extraConfig`.

Another advantage is that OLC configuration can be modified without restarting the server. It is probably possible for Nix to take advantage of this, by use of a script that queries a running server for the current configuration and calculates the diff and applies that, but I have no need for this so I haven't implemented it.
