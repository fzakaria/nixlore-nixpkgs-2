From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Thu, 09 Feb 2023 17:42:23 +0000
Message-ID: <208269.rc1101822620@nixpkgs.nixlore.dev>
In-Reply-To: <208269.rc1101496947@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.rc1101496947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1101822620
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -140,7 +140,10 @@ let
>          else if config.fsType == "reiserfs" then "-q"
>          else null;
>      in {
> -      options = mkIf config.autoResize [ "x-nixos.autoresize" ];
> +      options = mkMerge [
> +        (mkIf config.autoResize [ "x-nixos.autoresize" ])
> +        (mkIf (utils.fsNeededForBoot config) [ "x-initrd.mount" ])
> +      ];

@SuperSandro2000 Looks like no:

```
error: A definition for option `nodes.machine.fileSystems."/mnt".options' is not of type `non-empty (list of string (with check: non-empty))'. Definition values:
       - In `/nix/store/hncd2hanr43scbs0rinn353jipr55k8n-source/nixos/modules/virtualisation/qemu-vm.nix': [ ]
(use '--show-trace' to show detailed location information)
```
