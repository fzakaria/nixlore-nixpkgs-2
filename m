From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 21:00:39 +0000
Message-ID: <166879.rc848865587@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc848348642@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc848348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r848865587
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

I would love to do that but I can't figure out how to thread the reference to `${buildPackages.file}` down into `setup.sh`.  Also even if I could do that, it would create a circular dependency in many cases, wouldn't it?  If you have ideas on how to do this please give me a hint and I will investigate this.  It really belongs in `fixLibtool()` if it is possible to put it there.

By the way, speaking of crazy circular dependencies, the `./configure` script that ships with `file-5.41.tar.gz` tries to call `/usr/bin/file`!  The package *ships with* a circular dependency!  Talk about crazy...
