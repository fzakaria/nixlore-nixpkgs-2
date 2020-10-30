From: "takagiy" <takagiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Fri, 30 Oct 2020 05:41:12 +0000
Message-ID: <101852.rc514882353@nixpkgs.nixlore.dev>
In-Reply-To: <101852.rc514569057@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.rc514569057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r514882353
X-GitHub-Login: takagiy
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

Thank you.
I was not sure what default value of this option should be. I’ll add some packages mentioned in example/config (something like rofi, urxvt, light and dust), and feh and hsetroot too (probably needed to set the desktop background).
Maybe, should some lock things be present? The original config uses [displayctl](https://github.com/aesophor/displayctl), an wrapper of i3lock-color, etc., which is, however, not in nixpkgs.
