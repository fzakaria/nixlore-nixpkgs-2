From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 17:02:40 +0000
Message-ID: <233707.rc1739141237@nixpkgs.nixlore.dev>
In-Reply-To: <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739141237
X-GitHub-Login: philiptaron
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

`config.depends != [ ]` could also be `0 < lib.length config.depends` and since that doesn't rely on Nix's quite odd equality semantics I do tend to prefer it.

The expression `utils.fsNeededForBoot config -> _config.boot.initrd.systemd.enable` has the following truth table:

|`utils.fsNeededForBoot config`|`_config.boot.initrd.systemd.enable`|value|
|-----|----|-----|
|false|false|true|
|false|true|true|
|true|false|false|
|true|true|true|

So, this expression is saying that if there's a non-empty list of `depends`, and in every case except for `_config.boot.initrd.systemd.enable`, add these `x-systemd.requires-mounts-for` lines.

I'll note a few things:

1. `utils.fsNeededForBoot config` is used twice here and extracting it in a named variable with `let` would make both uses clearer.
2. This is the first and only time that `/sysroot` is named in this file. Is there a place that could be linked to document or reference the structure of the initrd?
3. It's not clear immediately what the semantics of `x-systemd.requires-mounts-for=` (with nothing after it) is. That's the case when `utils.fsNeededForBoot config` is `false`. A comment explaining why that's appropriate and what it does would be excellent.
