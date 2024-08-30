From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 19:00:54 +0000
Message-ID: <233707.rc1739284143@nixpkgs.nixlore.dev>
In-Reply-To: <233707.rc1739141237@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.rc1739141237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739284143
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

> what your truth table shows

Yeah, I thought I had typed `== false` but obviously not. We're in agreement here about what's happening.

> Re-parenthesizing

That change makes this **significantly** clearer. I did not understand how this would render, as my commentary shows.
