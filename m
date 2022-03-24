From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:13:52 +0000
Message-ID: <164943.rc834596728@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc834591738@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc834591738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834596728
X-GitHub-Login: ElvishJerricco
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

systemd has the path to util-linux's mount hard coded in its binary. Plus, busybox wouldn't make the initrd any smaller (I've tried via overriding systemd with `util-linux = busybox`)
