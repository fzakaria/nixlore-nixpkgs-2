From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Wed, 08 Jul 2020 08:33:48 +0000
Message-ID: <89444.rc451375699@nixpkgs.nixlore.dev>
In-Reply-To: <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r451375699
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinnwand.nix b/nixos/modules/services/misc/pinnwand.nix
> @@ -0,0 +1,62 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.pinnwand = {
> +      description = "Pinnwannd HTTP Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      unitConfig.Documentation = "https://pinnwand.readthedocs.io/en/latest/";
> +      serviceConfig = {

This software has a very specific purpose so it would be easy enough to throw on a few additional `systemd` hardening features.
