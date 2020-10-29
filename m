From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Thu, 29 Oct 2020 21:09:02 +0000
Message-ID: <101852.rc514569057@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r514569057
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/wmderland.nix b/nixos/modules/services/x11/window-managers/wmderland.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +{
> +  options.services.xserver.windowManager.wmderland = {
> +    enable = mkEnableOption "wmderland";
> +
> +    extraPackages = mkOption {
> +      type = with types; listOf package;
> +      default = with pkgs; [ rofi ];

I think it might be relevant to provide more default packages?

**For comparison**

Sway
https://github.com/NixOS/nixpkgs/blob/1ab68981ef9959c2db9c5e3331762c4bd53e2cf9/nixos/modules/programs/sway.nix#L88-L91
I3
https://github.com/NixOS/nixpkgs/blob/e57cbfc0484759d741d8f11708ca0c78867adcf9/nixos/modules/services/x11/window-managers/i3.nix#L42
