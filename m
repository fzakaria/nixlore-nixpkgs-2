From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: add services.getty.loginOptions
Date: Fri, 08 Jan 2021 13:55:21 +0000
Message-ID: <108497.rc553956364@nixpkgs.nixlore.dev>
In-Reply-To: <108497.rc553752878@nixpkgs.nixlore.dev>
References: <108497@nixpkgs.nixlore.dev> <108497.rc553752878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108497#discussion_r553956364
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -3,9 +3,19 @@
> [...]
> +    "--login-options" cfg.loginOptions
> +  ];
>  
> -  autologinArg = optionalString (config.services.getty.autologinUser != null) "--autologin ${config.services.getty.autologinUser}";
> -  gettyCmd = extraArgs: "@${pkgs.util-linux}/sbin/agetty agetty --login-program ${pkgs.shadow}/bin/login ${autologinArg} ${extraArgs}";
> +  gettyCmd = extraArgs:
> +    "@${pkgs.util-linux}/sbin/agetty agetty ${escapeShellArgs loginArgs} "
> +      + extraArgs;

The line was getting too long for my liking.
