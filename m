From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement and test hibernation
Date: Wed, 13 Apr 2022 21:21:40 +0000
Message-ID: <168477.rc849909788@nixpkgs.nixlore.dev>
In-Reply-To: <168477.rc849409875@nixpkgs.nixlore.dev>
References: <168477@nixpkgs.nixlore.dev> <168477.rc849409875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168477#discussion_r849909788
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -59,7 +59,10 @@ let
>        ${if config.boot.initrd.systemd.enable then ''
>          cp ${config.system.build.bootStage2} $out/prepare-root
>          substituteInPlace $out/prepare-root --subst-var-by systemConfig $out
> -        ln -s "$systemd/lib/systemd/systemd" $out/init
> +        # This must not be a sylink or the abs_path of the grub builder for the tests
> +        # will resolve the symlink and we end up with a path that doesn't point to a
> +        # system closure.
> +        cp "$systemd/lib/systemd/systemd" $out/init

That would touch the `init=` parameter in the grub builder, something I don't feel comfortable doing.
Also it's not unlikely that this would happen with real systems as well, I didn't check further
