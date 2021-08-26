From: "p3psi-boo" <p3psi-boo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfswm: support custom package
Date: Thu, 26 Aug 2021 16:38:59 +0000
Message-ID: <135108.rc696801563@nixpkgs.nixlore.dev>
In-Reply-To: <135108.rc694001545@nixpkgs.nixlore.dev>
References: <135108@nixpkgs.nixlore.dev> <135108.rc694001545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135108#discussion_r696801563
X-GitHub-Login: p3psi-boo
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

I think so.
