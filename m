From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Thu, 09 Feb 2023 17:48:13 +0000
Message-ID: <208269.rc1101828482@nixpkgs.nixlore.dev>
In-Reply-To: <208269.rc1101496947@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.rc1101496947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1101828482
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

Oh I see. It does *technically* work as far as the module system is concerned. The issue is that ordinarily the default for this option is `["defaults"]`. But by using `options = [ (mkIf ...) ]` instead of `options = mkMerge [ (mkIf ...) ]`, we are unconditionally setting the option to a list, meaning the default of `["defaults"]` *never* applies, and we end up with an empty list if both `mkIf` conditions are false. But this option is declared such that it can't be an empty list (presumably because with no options we want `"defaults"` and because you can't just use an empty string to indicate no value in `/etc/fstab`)
