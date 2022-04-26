From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Tue, 26 Apr 2022 19:37:44 +0000
Message-ID: <169047.rc859080368@nixpkgs.nixlore.dev>
In-Reply-To: <169047.rc859075890@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.rc859075890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r859080368
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/xfs.nix b/nixos/modules/tasks/filesystems/xfs.nix
> @@ -15,14 +15,14 @@ in
>  
>      boot.initrd.availableKernelModules = mkIf inInitrd [ "xfs" "crc32c" ];
>  
> -    boot.initrd.extraUtilsCommands = mkIf inInitrd
> +    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !boot.initrd.systemd.enable)

Fix: #170471
