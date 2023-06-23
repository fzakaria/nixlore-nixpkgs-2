From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix `boot.zfs.requestEncryptionCredentials = [ ]`
Date: Fri, 23 Jun 2023 21:22:54 +0000
Message-ID: <207576.rc1240414941@nixpkgs.nixlore.dev>
In-Reply-To: <207576.patch.b60b0f2deb84@nixpkgs.nixlore.dev>
References: <207576@nixpkgs.nixlore.dev> <207576.patch.b60b0f2deb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207576#discussion_r1240414941
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -100,6 +100,7 @@ let
>    getKeyLocations = pool:
>      if isBool cfgZfs.requestEncryptionCredentials
>      then "${cfgZfs.package}/sbin/zfs list -rHo name,keylocation,keystatus ${pool}"
> +    else if (filter (x: datasetToPool x == pool) cfgZfs.requestEncryptionCredentials) == [ ] then ":"

nit: Extract the repeated `(filter ..)` with a `let .. in ..` expression.
