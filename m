From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Fri, 22 Sep 2023 00:05:08 +0000
Message-ID: <256526.rc1333716403@nixpkgs.nixlore.dev>
In-Reply-To: <256526.rc1333564197@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev> <256526.rc1333564197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526#discussion_r1333716403
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -71,7 +71,7 @@ in
>          services.nfs.server.createMountPoints = true;
>          services.nfs.server.exports =
>            ''
> -            /data *(rw,no_root_squash,fsid=0,sec=krb5p)
> +            /data *(rw,no_root_squash,fsid=1,sec=krb5p)

Yeah, this "fix" is to make the test fail. It currently passes even though NFS4 is broken for many users.
