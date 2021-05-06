From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 12:02:35 +0000
Message-ID: <121895.rc627355605@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627308087@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627308087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627355605
X-GitHub-Login: dotlambda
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

Still, I think we should write a very simple test, e.g. using https://docs.python.org/3/library/http.server.html.
