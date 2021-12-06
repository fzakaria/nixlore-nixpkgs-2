From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 06 Dec 2021 18:14:17 +0000
Message-ID: <138386.rc763254794@nixpkgs.nixlore.dev>
In-Reply-To: <138386.rc754381799@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.rc754381799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r763254794
X-GitHub-Login: Yarny0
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

In the spirit of other packages with variable configuration features, I added an option `enableGui` that switches the Java GUI or or off.  The `null` default values are dropped, so the `jdk8` variable is simply ignored if `enableGui=false`.
