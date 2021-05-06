From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 11:43:52 +0000
Message-ID: <121895.rc627343935@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627308087@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627308087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627343935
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

from https://lists.freedesktop.org/archives/systemd-devel/2018-September/041386.html:
> They're opposites. AmbientCapabilities= will *grant* the listed
capabilities automatically, while CapabilityBoundingSet= will *limit* what
capabilities the process may receive from any sources (even limiting suid).

I've tested multiple ports and everything seems to work.
