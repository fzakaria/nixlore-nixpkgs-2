From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: skip fsck for bind mounts
Date: Sun, 03 Jul 2022 15:57:37 +0000
Message-ID: <180008.rc912505838@nixpkgs.nixlore.dev>
In-Reply-To: <180008.rc912503458@nixpkgs.nixlore.dev>
References: <180008@nixpkgs.nixlore.dev> <180008.rc912503458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180008#discussion_r912505838
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -280,7 +280,8 @@ in
>      environment.etc.fstab.text =
>        let
>          fsToSkipCheck = [ "none" "bindfs" "btrfs" "zfs" "tmpfs" "nfs" "vboxsf" "glusterfs" "apfs" ];
> -        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck;
> +        isBindMount = fs: any (o: o == "bind") fs.options;
> +        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;

I'll do that in a different PR though.
