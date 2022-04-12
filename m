From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 21:55:31 +0000
Message-ID: <166879.rc848903520@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc848348642@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc848348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r848903520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -181,6 +181,26 @@ with pkgs;
>        }
>      '');
>  
> +  # libtool.m4 prior to version 2.4.7 invokes "/usr/bin/file", and is vendored into many ./configure scripts
> +  replaceUsrBinFile =

See #168413 for a much, much simpler solution that simply (a) patches configure scripts unconditionally and (b) includes `file` in stdenv's `common-path.nix`.

I'm running a rebuild-the-world on that PR, it'll take all day.

I would appreciate insight on whether or not that approach is considered mergeable if it works.  If so, I would much prefer it.  It's [basically a two-line change](https://github.com/NixOS/nixpkgs/pull/168413/commits/00c6dd8e765afda9f9f951a74296d09328bb49e7) plus a workaround for libidn2 trying to autoreconf itself.
