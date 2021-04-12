From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Mon, 12 Apr 2021 15:03:39 +0000
Message-ID: <118269.rc611710906@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.fb60c27d9304@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.fb60c27d9304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r611710906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/9pfs/default.nix b/pkgs/tools/filesystems/9pfs/default.nix
> @@ -10,6 +10,13 @@ stdenv.mkDerivation {
>      sha256 = "007s2idsn6bspmfxv1qabj39ggkgvn6gwdbhczwn04lb4c6gh3xc";
>    };
>  
> +  # Upstream development has stopped and is no longer accepting patches
> +  # https://github.com/mischief/9pfs/pull/3
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    sed -i '1s/^/typedef unsigned long ulong;\n/' libc.h
> +    substituteInPlace 9pfs.c --replace 'MSIZE' 'MSIZE_9P'

I would prefer a patch instead of a silently failing sed.
