From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 20:46:36 +0000
Message-ID: <89572.rc453361668@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc441845633@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc441845633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r453361668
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

I disagree about modifying `allowedAccess` in case of future modifications upstream. I think renaming `interfaces` makes sense as the option doesn't change.
