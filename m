From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 19:28:33 +0000
Message-ID: <247118.rc1285112799@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1285042413@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1285042413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285112799
X-GitHub-Login: Tom-Hubrecht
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

I added `secretFiles` options for this
