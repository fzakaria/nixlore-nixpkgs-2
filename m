From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Tue, 04 Apr 2023 23:27:54 +0000
Message-ID: <221730.rc1157860002@nixpkgs.nixlore.dev>
In-Reply-To: <221730.patch.e6e8c6a2d566@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev> <221730.patch.e6e8c6a2d566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#discussion_r1157860002
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/hyprland.nix b/nixos/modules/programs/hyprland.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      sessionVariables = {
> +        NIXOS_OZONE_WL = mkDefault "1";
> +      };

I'm a little hesitant to force this by default even though it's not as experimental of an environment variable anymore

Does anyone else have thoughts on this?

(And perhaps at some point the env var should just be removed and wayland support automatically be enabled at all chromium-ish packages -- who knows if/when that'll happen though)
