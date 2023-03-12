From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:37:24 +0000
Message-ID: <209870.rc1133343022@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133343022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -292,6 +312,70 @@ in
> [...]
> +            # "gcc-stage1".  Unfortunately "stage" is already reserved for the
> +            # layers of stdenv, so using "stage" in the name of this package
> +            # would cause massive confusion.
> +            #
> +            # Gcc calls its "stage1" compiler `xgcc` (--disable-bootstrap results
> +            # in `xgcc` being copied to $prefix/bin/gcc).  So we imitate that.
> +            #
> +            name = "xgcc";

We should use passthru for that instead of special casing name.
