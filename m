From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sun, 02 May 2021 01:57:34 +0000
Message-ID: <120526.rc624598845@nixpkgs.nixlore.dev>
In-Reply-To: <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev> <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#discussion_r624598845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -245,22 +245,84 @@ in {
> [...]
>        '');
> -      serviceConfig = {
> -        ExecStart = "${package}/bin/hass --config '${cfg.configDir}'";
> +      serviceConfig = let
> +        # List of capabilities to equip home-assistant with, depending on configured components
> +        capabilities = [
> +          # Empty string first, so we will never accidentally have an empty capability bounding set
> +          ""

Went with an empty string as recommended in https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830685115.
