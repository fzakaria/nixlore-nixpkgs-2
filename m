From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Thu, 25 Jan 2024 16:24:59 +0000
Message-ID: <246055.rc1466624821@nixpkgs.nixlore.dev>
In-Reply-To: <246055.rc1466602980@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev> <246055.rc1466602980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#discussion_r1466624821
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,60 +1,168 @@
> [...]
> +      '';
>      };
>    };
> +
> +  config = mkMerge [
> +    (mkIf cfg.enable {
> +      # For backwards compatibility
> +      services.netbird.tunnels.wt0.stateDir = "netbird";

I mean, the `enable` option is only for backwards compat, if the user wants to change teh stateDir for `wt0`, then the way is to declare it through `tunnels.wt0`, and don't set the enable option
