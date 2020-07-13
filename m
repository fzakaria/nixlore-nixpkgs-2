From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Mon, 13 Jul 2020 15:37:49 +0000
Message-ID: <93024.rc453741075@nixpkgs.nixlore.dev>
In-Reply-To: <93024.rc453382718@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.rc453382718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r453741075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -1,17 +1,61 @@
> [...]
> +in {
> +  options.services.lvm = {
> +    dmeventd.enable = mkEnableOption "the LVM dmevent daemon";
> +    boot.thin.enable = mkEnableOption "support for booting from ThinLVs";
>    };
>  
> +  config = let
> +    pkg = if cfg.dmeventd.enable then pkgs.lvm2_dmeventd else pkgs.lvm2;

Good idea, exposed as an internal option.
