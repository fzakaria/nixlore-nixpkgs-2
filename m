From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 13:24:57 +0000
Message-ID: <124435.rc641546509@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641512883@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641512883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641546509
X-GitHub-Login: pstn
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

I guess just asserting that the nginx vhost is disabled would be a solution. At the point where an administrator sets a specific port in there, they'll probably want to do their own thing anyway.
