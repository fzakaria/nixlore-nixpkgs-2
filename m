From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Sat, 05 Jun 2021 13:37:23 +0000
Message-ID: <125687.rc645992282@nixpkgs.nixlore.dev>
In-Reply-To: <125687.rc645913157@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.rc645913157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r645992282
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -0,0 +1,126 @@
> [...]
> +      description = "Lines added verbatim to the configuration file.";
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    users.users.soju = {

I was just trying to offer some helpful suggestions based on https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md.

I think having the user set `extraGroups` sounds time consuming as well... I would suggest using the `useACMEHost` pattern you will find in NixOS to take care of it for the sysadmin! Let me know if you need any advice or help on that.
