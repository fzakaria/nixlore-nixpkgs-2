From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfswm: support custom package
Date: Mon, 23 Aug 2021 14:02:55 +0000
Message-ID: <135108.rc694001545@nixpkgs.nixlore.dev>
In-Reply-To: <135108.patch.9e507a931486@nixpkgs.nixlore.dev>
References: <135108@nixpkgs.nixlore.dev> <135108.patch.9e507a931486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135108#discussion_r694001545
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/clfswm.nix b/nixos/modules/services/x11/window-managers/clfswm.nix
> @@ -8,17 +8,28 @@ in
> [...]
> -    services.xserver.windowManager.clfswm.enable = mkEnableOption "clfswm";
> +    services.xserver.windowManager.clfswm = {
> +      enable = mkEnableOption "clfswm";
> +      package = mkOption {
> +        type        = types.package;
> +        default     = pkgs.lispPackages.clfswm;
> +        defaultText = "pkgs.lispPackages.clfswm";
> +        example     = "pkgs.lispPackages.clfswm";

`example` isn't overly useful. Can you put something about custom packages in the `description`, if appropriate? Other than that, LGTM :+1:
