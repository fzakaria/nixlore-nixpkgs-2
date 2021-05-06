From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 15:59:21 +0000
Message-ID: <121895.rc627553792@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627308087@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627308087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627553792
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,111 @@
> [...]
> +            ${pkgs._6tunnel}/bin/6tunnel -d ${toString tunnel.port} "${tunnel.host}" ${optionalString (tunnel.remotePort != null) (toString tunnel.remotePort)}
> +          '';
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +          # Hardening
> +          DynamicUser = true;
> +          Group = "nogroup";
> +          AmbientCapabilities = "CAP_NET_BIND_SERVICE";

I had something else to do in the meantime, so it took a little longer, but I'm finished now. Can you have a look please?
