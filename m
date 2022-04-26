From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Tue, 26 Apr 2022 19:31:49 +0000
Message-ID: <169047.rc859075890@nixpkgs.nixlore.dev>
In-Reply-To: <169047.patch.160fb93fdc41@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.patch.160fb93fdc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r859075890
X-GitHub-Login: yu-re-ka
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

This is failing to evaluate:

```
error: undefined variable 'boot'

       at /nix/store/28rp3yj7jf5rxmv2qc1wa5xkxjdx7905-source/nixos/modules/tasks/filesystems/xfs.nix:18:57:

           17|
           18|     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !boot.initrd.systemd.enable)
             |                                                         ^
           19|       ''
(use '--show-trace' to show detailed location information)
```
