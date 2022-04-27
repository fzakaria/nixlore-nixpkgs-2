From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Wed, 27 Apr 2022 17:43:17 +0000
Message-ID: <170460.rc860087723@nixpkgs.nixlore.dev>
In-Reply-To: <170460.rc859713666@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.rc859713666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r860087723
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

Using `${samba}/bin/net` is also a bad idea because there is `services.samba.package` which is not necessarily the same as `samba`. To prevent diverging version the easiest way is to rely on `/run/current-system/sw/bin/net`.
