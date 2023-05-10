From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: ensure /sbin/init is updated on nixos-rebuild boot
Date: Wed, 10 May 2023 16:30:53 +0000
Message-ID: <231097.rc1190154348@nixpkgs.nixlore.dev>
In-Reply-To: <231097.rc1190083826@nixpkgs.nixlore.dev>
References: <231097@nixpkgs.nixlore.dev> <231097.rc1190083826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231097#discussion_r1190154348
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -161,6 +161,11 @@ in
>        extraCommands = "mkdir -p proc sys dev";
>      };
>  
> +    system.build.installBootLoader = pkgs.writeScript "install-lxd-sbin-init.sh" ''
> +      #!${pkgs.runtimeShell}
> +      ln -fs "$1/init" /sbin/init

The fresh image case should be handled by https://github.com/NixOS/nixpkgs/blob/9846599a67e75adf907389a487b111cdd6a5436d/nixos/modules/virtualisation/lxc-container.nix#L150
