From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:37:28 +0000
Message-ID: <209325.rc1069384752@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069384752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gkraken.nix b/nixos/modules/hardware/gkraken.nix
> @@ -3,16 +3,17 @@
> [...]
> +    enable = mkEnableOption (mdDoc "gkraken's udev rules for NZXT AIO liquid coolers");
>    };
>  
>    config = mkIf cfg.enable {
> -    services.udev.packages = with pkgs; [
> -      gkraken
> -    ];
> +    services.udev.packages = [ pkgs.gkraken ];

For me the line before the change was so easy to understand that I can parse it at first glimpse without thinking. I can no longer do that with ``pkgs.`` especially if there are multiple.
