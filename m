From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:26:09 +0000
Message-ID: <164943.rc834606692@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc834591738@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc834591738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834606692
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,376 @@
> [...]
> +      objects = [
> +        { object = "${cfg.package}/lib/systemd/systemd"; symlink = "/init"; }
> +        { object = stage1Units; symlink = "/etc/systemd/system"; }
> +
> +        # TODO: Limit this to the bare necessities
> +        { object = "${cfg.package}/lib"; }
> +
> +        { object = "${cfg.package.util-linux}/bin/mount"; }

I assume this is because busybox contains a lot of tools, all shipped in the same binary.

We'd need to replace some more other tools, which might possibly cause breakage. Not sure if it's worth the effort.
