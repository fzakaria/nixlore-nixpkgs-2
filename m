From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 22 Nov 2021 15:23:03 +0000
Message-ID: <138386.rc754381799@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r754381799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -1,15 +1,17 @@
> [...]
>  , makeWrapper
>  , procps
> -, zlib
> +, gnugrep
>  # optional packages that enable certain features
> +, lvm2 ? null  # LVM image backup and restore functions
>  , acl ? null  # EXT2/EXT3/XFS ACL support
>  , jdk8 ? null  # Java GUI

```suggestion
, lvm2 ? null  # LVM image backup and restore functions
, acl ? null  # EXT2/EXT3/XFS ACL support
, jdk8 ? null  # Java GUI
```
those are never null and overriding something with null is discouraged.
