From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sun, 03 Oct 2021 10:39:28 +0000
Message-ID: <140309.rc720807665@nixpkgs.nixlore.dev>
In-Reply-To: <140309.rc720744621@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.rc720744621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720807665
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gkraken.nix b/nixos/modules/hardware/gkraken.nix
> @@ -0,0 +1,18 @@
> [...]
> +{
> +  options.hardware.gkraken = {
> +    enable = mkEnableOption "gkraken's udev rules for NZXT AIO liquid coolers";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = with pkgs; [
> +      gkraken

I tried doing that & adding `gkraken.udev` instead but it refused to install the udev rules like that.
