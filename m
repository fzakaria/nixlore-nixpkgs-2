From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Fri, 27 Aug 2021 06:55:15 +0000
Message-ID: <135841.rc697197626@nixpkgs.nixlore.dev>
In-Reply-To: <135841.patch.a0e0efe6545e@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.patch.a0e0efe6545e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r697197626
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-control-center.nix b/nixos/modules/hardware/tuxedo-control-center.nix
> @@ -0,0 +1,68 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.hardware.tuxedo-control-center;
> +in
> +{
> +  options.hardware.tuxedo-control-center = {
> +    enable = mkEnableOption ''

when creating a setting using `mkEnableOption`, the description is automatically prefixed with `Whether to enable ${yourText}`.

So i suggest to either use a string here that can work with this prefix or updating the `description` field after calling this function.
