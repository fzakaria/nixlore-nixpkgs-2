From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:13:42 +0000
Message-ID: <124435.rc639268522@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639265634@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639265634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639268522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.conduit;
> +
> +  format = pkgs.formats.toml {};
> +  namespacedSettings.global = cfg.settings;

Let's just move global below the settings option and not do this dance. It's upstreams decision how they want their config nested.
