From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sat, 20 Jun 2020 16:11:23 +0000
Message-ID: <89572.rc443141789@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc441845633@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc441845633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r443141789
X-GitHub-Login: Ma27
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

Well, isn't the RFC meant as an addition for config options? Explicitly defined options for important stuff (and I'd consider the `interfaces` and `allowedAccess` sufficiently important) is still fine and with this we even have documentation and explicit type-checking for those as well.

> For the access-control option, there are more options than just allow and deny, so the user should be able to use those too.

How about fixing the option then?
