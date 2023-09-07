From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.41 -> 1.42
Date: Thu, 07 Sep 2023 12:40:45 +0000
Message-ID: <250222.rc1318545788@nixpkgs.nixlore.dev>
In-Reply-To: <250222.rc1318439081@nixpkgs.nixlore.dev>
References: <250222@nixpkgs.nixlore.dev> <250222.rc1318439081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250222#discussion_r1318545788
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman/default.nix b/pkgs/tools/networking/connman/connman/default.nix
> @@ -59,28 +59,21 @@ let inherit (lib) optionals; in
> [...]
> -      name = "CVE-2023-28488.patch";
> -      url = "https://git.kernel.org/pub/scm/network/connman/connman.git/patch/?id=99e2c16ea1cced34a5dc450d76287a1c3e762138";
> -      sha256 = "sha256-377CmsECji2w/c4bZXR+TxzTB7Lce0yo7KdK1oWfCVY=";
> -    })
> -  ] ++ lib.optionals stdenv.hostPlatform.isMusl [
> +    # simply the middle section of upstream commit a48864a2e5d2a725dfc6eef567108bc13b43857f
> +    # dist tarball is broken, hence this patch as a workaround
> +    ./create-libppp-compat.h.patch

Unfortunately it's only 1/3 of the diff associated with that commit, the other files already have the patch applied
