From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Tue, 24 Jan 2023 03:50:10 +0000
Message-ID: <209128.rc1084792791@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1068295403@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1068295403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1084792791
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,50 +44,73 @@ in stdenv.mkDerivation rec {
> [...]
> +  #
> +  # - A udev rules `/etc/udev/rules.d/99-fuse3.rules` to configure `/dev/fuse`.
> +  #   This is included in systemd-udevd default rules since very early time, thus unneeded.
> +  #   https://github.com/systemd/systemd/blob/0cf2dcf15402c60498165dbd3f14536766c05051/rules.d/50-udev-default.rules.in#L94
> +  #
> +  # - An example commented `/etc/fuse.conf`.
> +  #   In NixOS, we control and generate it in `nixos/modules/programs/fuse.nix`.
> +  #   Also the example actually enables nothing.

> I meant the docs output.

If we split the current `common` output further into `udev` and `docs` outputs. What should the top-level `fuse-common` point to? It is not used in nixpkgs now though.
