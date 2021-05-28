From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 13:15:30 +0000
Message-ID: <124435.rc641540026@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641512883@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641512883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641540026
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,233 @@
> [...]
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts.${cfg.settings.global.server_name} = {
> +          enableACME = mkDefault true;
> +          forceSSL = mkDefault true;
> +          locations."= /.well-known/matrix/server".extraConfig =
> +          let
> +            server = { "m.server" = "${cfg.settings.global.server_name}:443"; };

No. The server name may contain a port number, and it may be different to the port setting. The port setting only refers to the port on the local host, behind the reverse proxy. If the server has a port in the name, it will be the public one from before the reverse proxy. Specifying a port is required if no `.well-known` is used (IIRC), so forbidding it is not an option.
