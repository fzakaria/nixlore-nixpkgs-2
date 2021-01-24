From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Sun, 24 Jan 2021 10:22:42 +0000
Message-ID: <110571.rc563270244@nixpkgs.nixlore.dev>
In-Reply-To: <110571.r574915359@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev> <110571.r574915359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#discussion_r563270244
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
> @@ -17,6 +17,11 @@ in stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> +  # GCC 10 changed this default, causing cpio not to compile. This was
> +  # necessary as of Jan 2021 (version 2.13); if a new release comes out, check
> +  # if it's still needed and remove it if not.
> +  NIX_CFLAGS_COMPILE = "-fcommon";

The darwin stdenv contains cpio, but we can avoid the rebuild:
```suggestion
  NIX_CFLAGS_COMPILE = if stdenv.cc.isGNU then "-fcommon" else null;
```
