From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: ensure /sbin/init is updated on nixos-rebuild boot
Date: Mon, 15 May 2023 12:00:34 +0000
Message-ID: <231097.rc1193736437@nixpkgs.nixlore.dev>
In-Reply-To: <231097.rc1190083826@nixpkgs.nixlore.dev>
References: <231097@nixpkgs.nixlore.dev> <231097.rc1190083826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231097#discussion_r1193736437
X-GitHub-Login: aanderse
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

Any strong opinions on this, or should I mark it as resolved? @Mic92?
