From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Sat, 30 Apr 2022 20:51:03 +0000
Message-ID: <170460.rc862395101@nixpkgs.nixlore.dev>
In-Reply-To: <170460.rc859713666@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.rc859713666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r862395101
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -68,7 +68,7 @@ let
>            # And if it's enabled by default, only change that if we explicitly disable python to remove python from the closure
>            nfs-utils.override (old: { enablePython = old.enablePython or true && enablePython; })
>          }/bin/exportfs"
> -        substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "${samba}/bin/net"
> +        substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "/run/current-system/sw/bin/net"

And if `getenv` returns `NULL` everything will blow up. Please don't do this, this is by far the worst of all options.
