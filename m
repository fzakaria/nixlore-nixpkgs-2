From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 21 Feb 2022 22:45:27 +0000
Message-ID: <161280.rc811464193@nixpkgs.nixlore.dev>
In-Reply-To: <161280.patch.826c21549169@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.patch.826c21549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811464193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclx/default.nix b/pkgs/development/libraries/tclx/default.nix
> @@ -1,18 +1,17 @@
> [...]
> +    url = "mirror://sourceforge/tclx/tclx${version}.tar.bz2";
>      sha256 = "1v2qwzzidz0is58fd1p7wfdbscxm3ip2wlbqkj5jdhf6drh1zd59";
>    };
>  
>    # required in order for tclx to properly detect tclx.tcl at runtime
>    postInstall = ''
> -    ln -s $prefix/lib/tclx${version} $prefix/lib/tclx${version}/tclx${version}
> +    ln -s $prefix/lib/tclx${lib.versions.majorMinor version} $prefix/lib/tclx${lib.versions.majorMinor version}/tclx${lib.versions.majorMinor version}

Lets move this into a let in to also keep the line a bit shorter.
