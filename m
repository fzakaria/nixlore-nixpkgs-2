From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/autostart: add xdg.autostart.packages
Date: Mon, 08 Apr 2024 14:24:43 +0000
Message-ID: <252508.rc1555933958@nixpkgs.nixlore.dev>
In-Reply-To: <252508.rc1555919277@nixpkgs.nixlore.dev>
References: <252508@nixpkgs.nixlore.dev> <252508.rc1555919277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252508#discussion_r1555933958
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
> @@ -1,26 +1,40 @@
> [...]
>        default = true;
>        description = lib.mdDoc ''
>          Whether to install files to support the
>          [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html).
>        '';
>      };
> +    xdg.autostart.packages = lib.mkOption {
> +      type = with lib.types; listOf package;

So all of them will be added... I thought the user can solve that with a wrapper. Or it's better to use the path to the desktop files directly?
