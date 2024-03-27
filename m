From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Wed, 27 Mar 2024 17:50:58 +0000
Message-ID: <258520.rc1541582053@nixpkgs.nixlore.dev>
In-Reply-To: <258520.patch.d772ac182f94@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.patch.d772ac182f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1541582053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -25,6 +25,10 @@ let
>  
>      ${cfg.extraConfig}
>    '';
> +
> +  sojuctl = pkgs.writeShellScriptBin "sojuctl" ''
> +    exec ${pkgs.soju}/bin/sojuctl --config ${configFile} "$@"
> +  '';

We should use wrapProgram for this. Also it might be worth it to add a package option, too.
