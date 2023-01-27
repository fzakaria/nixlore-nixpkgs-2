From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Fri, 27 Jan 2023 02:54:17 +0000
Message-ID: <210075.rc1088543793@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1088543271@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1088543271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1088543793
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, findutils
> +, glibc
> +, gnugrep
> +, gnused
> +, gnutar
> +, gzip
> +, kbd
> +, lvm2

Technically you don't just remove optional dependencies. It makes sense for nix to have multiple entrypoints, so you can have a base package with just the minimum, then have flags that enable various features, then provide entrypoints that enable those flags as alternative entrypoints.

See things like vim, which as a `vimHugeX` variant.
