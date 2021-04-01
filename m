From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:54:51 +0000
Message-ID: <118269.rc605877495@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.15204342ee1d@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.15204342ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605877495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/svnfs/default.nix b/pkgs/tools/filesystems/svnfs/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +  # Darwin if FUSE_USE_VERSION isn't set at configure time.
> +  #
> +  # NOTE: Make sure the value of FUSE_USE_VERSION specified here matches the
> +  # actual version used in the source code:
> +  #
> +  #     $ tar xf "$(nix-build -A svnfs.src)"
> +  #     $ grep -R FUSE_USE_VERSION
> +  configureFlags = lib.optional stdenv.isDarwin "CFLAGS=-DFUSE_USE_VERSION=25";

```suggestion
  configureFlags = lib.optionals stdenv.isDarwin [ "CFLAGS=-DFUSE_USE_VERSION=25" ];
```
