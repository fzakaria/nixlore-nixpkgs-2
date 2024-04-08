From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/autostart: add xdg.autostart.packages
Date: Mon, 08 Apr 2024 14:14:48 +0000
Message-ID: <252508.rc1555919277@nixpkgs.nixlore.dev>
In-Reply-To: <252508.patch.8342fde2b704@nixpkgs.nixlore.dev>
References: <252508@nixpkgs.nixlore.dev> <252508.patch.8342fde2b704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252508#discussion_r1555919277
X-GitHub-Login: jtojnar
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

A package can contain multiple applications. Not sure if it makes sense to care about that, though.
