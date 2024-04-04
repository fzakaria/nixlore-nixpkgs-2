From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Thu, 04 Apr 2024 06:30:04 +0000
Message-ID: <258520.rc1551001629@nixpkgs.nixlore.dev>
In-Reply-To: <258520.rc1541582053@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.rc1541582053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1551001629
X-GitHub-Login: olivia-fl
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

Making it a package option is a little weird, since it depends on the service module's `configFile` derivation. I don't know of any other packages that work like that.

For `wrapProgram`, are you suggesting `mkDerivation` in the service module that calls `wrapProgram` in `installPhase`, or something else?
