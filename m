From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 18:46:38 +0000
Message-ID: <233707.rc1739270136@nixpkgs.nixlore.dev>
In-Reply-To: <233707.rc1739141237@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.rc1739141237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739270136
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

> and in every case except for _config.boot.initrd.systemd.enable, add these x-systemd.requires-mounts-for lines.

No, the only time we *don't* add the `x-systemd.requires-mounts-for=` option is when it's `fsNeededForBoot` and `boot.initrd.systemd.enable == false`, which is what your truth table shows. i.e. If the file system is mounted in scripted initrd, we let scripted initrd's semantics handle `depends` (which, as the comment indicates, is handled by the sorting of file systems).

> It's not clear immediately what the semantics of x-systemd.requires-mounts-for= (with nothing after it) is. That's the case when utils.fsNeededForBoot config is false

No it isn't. Re-parenthesizing, it's `"x-systemd.requires-mounts-for=${(optionalString (utils.fsNeededForBoot config) "/sysroot") + x}"`, i.e. the `x` string is unconditional and always included. There should never be a `x-systemd.requires-mounts-for=` with no value.
