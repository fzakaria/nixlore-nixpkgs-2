From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: ensure /sbin/init is updated on nixos-rebuild boot
Date: Mon, 15 May 2023 12:26:43 +0000
Message-ID: <231097.rc1193763951@nixpkgs.nixlore.dev>
In-Reply-To: <231097.rc1190083826@nixpkgs.nixlore.dev>
References: <231097@nixpkgs.nixlore.dev> <231097.rc1190083826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231097#discussion_r1193763951
X-GitHub-Login: mkg20001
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

We can't use /run/current-system as "switch-to-configuration boot" would set the symlink to the wrong location (as current-system would still point to the old derivation on a new boot).

I suppose it was just a misguided suggestion trying to simplify the code.

Can we move on?
