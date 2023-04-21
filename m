From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Fri, 21 Apr 2023 21:12:19 +0000
Message-ID: <227208.rc1174166315@nixpkgs.nixlore.dev>
In-Reply-To: <227208.rc1174021248@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev> <227208.rc1174021248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#discussion_r1174166315
X-GitHub-Login: ElvishJerricco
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

Hm, I suppose I changed `wantedBy = ... ["local-fs.target"]` to `requiredBy = ... ["zfs-import.target"]`. So if any pool fails to import, then `zfs-import.target` will fail. But that is only *wanted* by `zfs.target`, so that would still be reached. Also, our `zfs-import-${pool}.service` *does* attempt to import pools degraded if possible.
