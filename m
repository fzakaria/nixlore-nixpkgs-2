From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 09:05:28 +0000
Message-ID: <121895.rc627224330@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627191017@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627191017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627224330
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,84 @@
> [...]
> +      nameValuePair "6tunnel-${toString tunnel.port}" {
> +        description = "6tunnel from ${toString tunnel.port} to ${tunnel.host}";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +          User = user;

You can use `AmbientCapabilities = "CAP_NET_BIND_SERVICE";` with `DynamicUser = true;` to allow binding to any port.
