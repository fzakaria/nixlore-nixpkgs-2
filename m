From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 19:02:26 +0000
Message-ID: <233707.rc1739285719@nixpkgs.nixlore.dev>
In-Reply-To: <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739285719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -136,10 +136,21 @@ let
> [...]
>        (mkIf config.autoFormat [ "x-systemd.makefs" ])
>        (mkIf (utils.fsNeededForBoot config) [ "x-initrd.mount" ])
> +      (mkIf
> +        # With scripted stage 1, depends is implemented by sorting 'config.system.build.fileSystems'
> +        (lib.length config.depends > 0 && (inInitrd -> moduleArgs.config.boot.initrd.systemd.enable))
> +        (
> +          map (
> +            x: "x-systemd.requires-mounts-for=${optionalString inInitrd "/sysroot" + x}"

What about:

```suggestion
            x: "x-systemd.requires-mounts-for=${optionalString inInitrd "/sysroot"}${x}"
```
