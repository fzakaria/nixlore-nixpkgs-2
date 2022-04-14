From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Thu, 14 Apr 2022 13:57:21 +0000
Message-ID: <168554.rc850473179@nixpkgs.nixlore.dev>
In-Reply-To: <168554.patch.1bea49d3bf33@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.patch.1bea49d3bf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r850473179
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -932,9 +981,27 @@ in
> [...]
> +
> +      additionalUpstreamUnits = [
> +        "cryptsetup-pre.target"
> +        "cryptsetup.target"
> +        "remote-cryptsetup.target"
> +      ];
> +      storePaths = [
> +        "${config.boot.initrd.systemd.package}/lib/systemd/systemd-cryptsetup"

This is covered by the `extraBin`, right? Not that it really matters technically.
