From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 12:31:55 +0000
Message-ID: <247118.rc1285042413@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285042413
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    services.netbird-server.settings = builtins.mapAttrs (_: mkDefault) {
> +      TURN_DOMAIN = cfg.settings.NETBIRD_DOMAIN;
> +      TURN_PORT = 3478;
> +      TURN_USER = "";
> +      TURN_PASSWORD = null;
> +      TURN_SECRET = "secret";

There should be a way to pass sensitive options via external file, all values passed to `services.netbird-server.settings` are going to be stored in nix store which is world-readable.
