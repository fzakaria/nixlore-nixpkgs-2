From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Wed, 27 Sep 2023 13:51:45 +0000
Message-ID: <255675.rc1338648139@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1338648139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +let
> +  cfg = config.programs.dolphin;
> +
> +  # This is needed to select the Breeze theme
> +  dolphin-stylized = pkgs.writeShellScriptBin "dolphin" ''
> +    export QT_STYLE_OVERRIDE="${cfg.style}"
> +    exec ${pkgs.libsForQt5.dolphin}/bin/dolphin

```suggestion
    exec -a ${lib.getExe pkgs.libsForQt5.dolphin}
```
