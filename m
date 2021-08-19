From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/lvm: add all tools from thin-provisioning-tools
Date: Thu, 19 Aug 2021 16:12:22 +0000
Message-ID: <132786.rc692277002@nixpkgs.nixlore.dev>
In-Reply-To: <132786.patch.f358f7326b81@nixpkgs.nixlore.dev>
References: <132786@nixpkgs.nixlore.dev> <132786.patch.f358f7326b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132786#discussion_r692277002
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -46,22 +46,32 @@ in {
> [...]
>        boot.initrd.preLVMCommands = ''
>            mkdir -p /etc/lvm
>            cat << EOF >> /etc/lvm/lvm.conf
> -          ${optionalString cfg.boot.thin.enable ''
> -            global/thin_check_executable = "$(command -v thin_check)"
> -          ''}
> +          ${optionalString cfg.boot.thin.enable (
> +            concatMapStrings "\n"

This is wrong, don't merge before it's fixed.
