From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 10:47:12 +0000
Message-ID: <121895.rc627310107@nixpkgs.nixlore.dev>
In-Reply-To: <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627310107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,111 @@
> [...]
> +  config = mkIf (cfg.tunnels != {}) {
> +
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) (map (tunnel: tunnel.port) cfg.tunnels);
> +    networking.firewall.allowedUDPPorts = mkIf (cfg.openFirewall) (map (tunnel: tunnel.port) cfg.tunnels);
> +
> +    systemd.services = listToAttrs (map (tunnel:
> +      nameValuePair "6tunnel-${toString tunnel.port}" {
> +        description = "6tunnel from ${toString tunnel.port} to ${tunnel.host}${if (tunnel.remotePort != null) then ":${toString tunnel.remotePort}" else ""}";

```suggestion
        description = "6tunnel from ${toString tunnel.port} to ${tunnel.host}${optionalString (tunnel.remotePort != null) ":${toString tunnel.remotePort}"}";
```
