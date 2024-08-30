From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 18:59:19 +0000
Message-ID: <233707.rc1739282387@nixpkgs.nixlore.dev>
In-Reply-To: <233707.rc1739141237@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.rc1739141237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739282387
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -140,6 +140,15 @@ let
>        (mkIf config.autoResize [ "x-systemd.growfs" ])
>        (mkIf config.autoFormat [ "x-systemd.makefs" ])
>        (mkIf (utils.fsNeededForBoot config) [ "x-initrd.mount" ])
> +      (mkIf
> +        # With scripted stage 1, depends is implemented by sorting 'config.system.build.fileSystems'
> +        (config.depends != [ ] && (utils.fsNeededForBoot config -> _config.boot.initrd.systemd.enable))

> This is the first and only time that /sysroot is named in this file. Is there a place that could be linked to document or reference the structure of the initrd?

The only real documentation that talks about `/sysroot` is `man bootup`, but we reference `/sysroot` in several places for systemd initrd so I'm not sure why this particular instance needs a link to documentation when the others don't.
