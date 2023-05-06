From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Sat, 06 May 2023 18:28:09 +0000
Message-ID: <227208.rc1186730912@nixpkgs.nixlore.dev>
In-Reply-To: <227208.rc1174021248@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev> <227208.rc1174021248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#discussion_r1186730912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -582,6 +582,8 @@ in
>              force = cfgZfs.forceImportRoot;
>              prefix = "/sysroot";
>            }) rootPools);
> +          targets.zfs-import.wantedBy = [ "zfs.target" ];
> +          targets.zfs.wantedBy = [ "initrd.target" ];

I'm not sure about having a generic name like `zfs.target`, could have something more descriptive?
