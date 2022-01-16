From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sun, 16 Jan 2022 22:48:21 +0000
Message-ID: <138386.rc785529046@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r785529046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -1,15 +1,20 @@
> [...]
>  , stdenv
> +, fetchurl
>  , autoPatchelfHook
> +, rpmextract
> +, openssl
> +, zlib
> +, lvm2  # LVM image backup and restore functions (optional)
> +, acl ? null  # EXT2/EXT3/XFS ACL support (optional)

```suggestion
, acl # EXT2/EXT3/XFS ACL support (optional)
```
``? null`` is not required for optional features.
