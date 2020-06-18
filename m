From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 18 Jun 2020 13:23:27 +0000
Message-ID: <89572.rc442221871@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc441845633@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc441845633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r442221871
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -139,10 +262,24 @@ in
> [...]
> -    # If networkmanager is enabled, ask it to interface with unbound.
> -    networking.networkmanager.dns = "unbound";
> -
>    };
>  
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "unbound" "interfaces" ] [ "services" "unbound" "settings" "server" "interface" ])
> +    (mkChangedOptionModule [ "services" "unbound" "allowedAccess" ] [ "services" "unbound" "settings" "server" "access-control" ] (

Indeed, but I thought it might make more sense to rename those to alert the user of changes in the module. For the `access-control` option, there are more options than just `allow` and `deny`, so the user should be able to use those too.
