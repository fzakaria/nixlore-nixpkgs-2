From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Wed, 12 Mar 2025 21:26:16 +0000
Message-ID: <170460.rc1992318641@nixpkgs.nixlore.dev>
In-Reply-To: <170460.patch.bd4128c317ac@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.patch.bd4128c317ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r1992318641
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -112,7 +112,7 @@ let
>                enablePython = old.enablePython or true && enablePython;
>              })
>            }/bin/exportfs"
> -          substituteInPlace ./lib/libshare/smb.h        --replace-fail "/usr/bin/net"            "${samba}/bin/net"
> +          substituteInPlace ./lib/libshare/smb.h        --replace-fail "/usr/bin/net"            "/run/current-system/sw/bin/net"

This assumes NixOS, but it seems unlikely that someone is using ZFS+SMB from Nix on non-NixOS. There are also a fair number of assumptions on `/run/current-system/sw/bin` in `pkgs/` already as well.

I’m not too concerned with the purity aspect since ZFS isn’t actually consuming Samba in any way other than the exe path.

---

The `samba` param at the top of the drv should be removed, though, as it’s unused.
