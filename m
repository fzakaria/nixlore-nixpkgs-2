From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/espanso: init module
Date: Thu, 20 Aug 2020 00:31:23 +0000
Message-ID: <93483.rc473474203@nixpkgs.nixlore.dev>
In-Reply-To: <93483.patch.fa56fcb69d41@nixpkgs.nixlore.dev>
References: <93483@nixpkgs.nixlore.dev> <93483.patch.fa56fcb69d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93483#discussion_r473474203
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -0,0 +1,25 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let cfg = config.services.espanso;
> +in {
> +  meta = { maintainers = with stdenv.lib.maintainers; [ numkem ]; };

`stdenv` isn't declared anywhere here, so you should just stick to `lib.maintainers`...
