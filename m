From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 03:21:33 +0000
Message-ID: <215222.rc1099611888@nixpkgs.nixlore.dev>
In-Reply-To: <215222.patch.efee1b5234eb@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.patch.efee1b5234eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099611888
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,100 @@
> [...]
> +        ExecStart = let
> +          args = lib.flatten (lib.mapAttrsToList (key: val:
> +            if lib.isBool val then
> +              if val then [ "-${key}" ] else [ ]
> +            else
> +              [ "-${key}" (lib.concatStringsSep "," (lib.toList (toString val))) ]
> +          ) cfg.settings);
> +        in "${pkgs.imaginary}/bin/imaginary ${lib.escapeShellArgs args}";

Exec* lines are not shell fragments, prefer `utils.escapeSystemdExecArgs` or weird errors may come out of the difference.
