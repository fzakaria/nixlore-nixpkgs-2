From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 12:57:10 +0000
Message-ID: <124435.rc641527637@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641512883@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641512883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641527637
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

Also as a note: This is for nginx to redirect back to itself. Otherwise the other servers would try to reach conduit on `tcp/8448`.
