From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 04 Aug 2023 17:21:07 +0000
Message-ID: <247118.rc1284677070@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1284676937@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1284676937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1284677070
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +      wantedBy = [ "netbird-management.service" ];
> +      serviceConfig = {
> +        EnvironmentFile = [ ];
> +        ExecStart = ''
> +          ${cfg.package}/bin/netbird-signal run \
> +            --port ${builtins.toString cfg.ports.signal} \
> +            --log-file console \
> +            --log-level DEBUG

(and should probably be exposed somehow in the configuration)
