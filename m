From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hockeypuck: init at 2.1.0
Date: Sun, 18 Jul 2021 18:09:45 +0000
Message-ID: <130528.rc671877930@nixpkgs.nixlore.dev>
In-Reply-To: <130528.rc671839185@nixpkgs.nixlore.dev>
References: <130528@nixpkgs.nixlore.dev> <130528.rc671839185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130528#discussion_r671877930
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hockeypuck.nix b/nixos/modules/services/security/hockeypuck.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.hockeypuck;
> +
> +  configFile = pkgs.writeText "hockeypuck.config" ''

You should either set the `default` values under `config.services.hockeypuck.settings` or use some recursive update function or else if anyone sets any value under `settings` it will erase your defaults.
