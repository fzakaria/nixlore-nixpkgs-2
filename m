From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: add settings option
Date: Thu, 01 Jul 2021 03:23:05 +0000
Message-ID: <128724.rc661943359@nixpkgs.nixlore.dev>
In-Reply-To: <128724.patch.6ea6734f7152@nixpkgs.nixlore.dev>
References: <128724@nixpkgs.nixlore.dev> <128724.patch.6ea6734f7152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128724#discussion_r661943359
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -5,7 +5,28 @@ with lib;
> [...]
>    cfg = config.networking.wireless.iwd;
>  in {
> -  options.networking.wireless.iwd.enable = mkEnableOption "iwd";
> +  options.networking.wireless.iwd = {
> +    enable = mkEnableOption "iwd";
> +
> +    settings = mkOption {
> +      type = (pkgs.formats.ini {}).type;

Maybe add `pkgs.formats.ini {}` in the `let` statement. 🤷‍♂️
