From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable keylocation=http://
Date: Wed, 19 Apr 2023 16:12:13 +0000
Message-ID: <226871.rc1171568289@nixpkgs.nixlore.dev>
In-Reply-To: <226871.patch.0f05321d784f@nixpkgs.nixlore.dev>
References: <226871@nixpkgs.nixlore.dev> <226871.patch.0f05321d784f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226871#discussion_r1171568289
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -76,6 +77,8 @@ let
>            nfs-utils.override (old: { enablePython = old.enablePython or true && enablePython; })
>          }/bin/exportfs"
>          substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "${samba}/bin/net"
> +        # Disable dynamic loading of libcurl
> +        substituteInPlace ./config/user-libfetch.m4   --replace "curl-config --built-shared" "true"

Why do we disable the dynamic loading?
