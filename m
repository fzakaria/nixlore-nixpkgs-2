From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Thu, 14 Apr 2022 13:56:05 +0000
Message-ID: <168554.rc850471829@nixpkgs.nixlore.dev>
In-Reply-To: <168554.patch.1bea49d3bf33@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.patch.1bea49d3bf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r850471829
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -853,6 +876,32 @@ in
>                        -> versionAtLeast kernelPackages.kernel.version "5.9";
>            message = "boot.initrd.luks.devices.<name>.bypassWorkqueues is not supported for kernels older than 5.9";
>          }
> +
> +        { assertion = config.boot.initrd.systemd.enable -> any (dev: !dev.fallbackToPassword) (attrValues luks.devices);

Shouldn't this be `all`, not `any`?
