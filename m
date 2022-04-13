From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement and test hibernation
Date: Wed, 13 Apr 2022 12:11:21 +0000
Message-ID: <168477.rc849409875@nixpkgs.nixlore.dev>
In-Reply-To: <168477.patch.ffb320378b4d@nixpkgs.nixlore.dev>
References: <168477@nixpkgs.nixlore.dev> <168477.patch.ffb320378b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168477#discussion_r849409875
X-GitHub-Login: ElvishJerricco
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

Should we fix the test instead?
