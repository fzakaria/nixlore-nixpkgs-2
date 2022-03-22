From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: don't delegate permissions to source's parent
Date: Tue, 22 Mar 2022 18:05:14 +0000
Message-ID: <165204.rc832476325@nixpkgs.nixlore.dev>
In-Reply-To: <165204.patch.45cea2747505@nixpkgs.nixlore.dev>
References: <165204@nixpkgs.nixlore.dev> <165204.patch.45cea2747505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165204#discussion_r832476325
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -16,48 +16,68 @@ let
>      lib.concatMapStrings (s: if lib.isList s then "-" else s)
>        (builtins.split "[^a-zA-Z0-9_.\\-]+" name);
>  
> -  # Function to build "zfs allow" commands for the filesystems we've
> +  # Explicitly use the booted system to guarantee the stable API needed by ZFS

Instead of calling `/run/booted-system/sw/bin/zfs` I'd prefer to have `path = [ "/run/booted-system/sw" ];` because `syncoid` may need `zpool` to get `feature@extensible_dataset`.
Also for clarity, I'd prefer to remove `buildAllowCommand` and directly use `zfs allow ${lib.escapeShellArgs [ cfg.user (concatStringsSep "," permissions) dataset ]}` in place of it.
