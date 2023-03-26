From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 26 Mar 2023 21:38:06 +0000
Message-ID: <209870.rc1148651900@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1133343022@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1133343022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1148651900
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

Do we even still need this? Maybe just overwrite pname to preserve pname+version which is usually expected for mkDerivation.
