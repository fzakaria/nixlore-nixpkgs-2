From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Thu, 21 Sep 2023 20:24:00 +0000
Message-ID: <256526.rc1333564935@nixpkgs.nixlore.dev>
In-Reply-To: <256526.rc1333564197@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev> <256526.rc1333564197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526#discussion_r1333564935
X-GitHub-Login: Mic92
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

Ah. It's actually not using fsid=0 that breaks it?
