From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 18:45:27 +0000
Message-ID: <189977.rc1014355762@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.2c2b799dba29@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.2c2b799dba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014355762
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
> @@ -73,7 +73,7 @@ while [ $# -gt 0 ]; do
>           --toolchain | -toolchain) shift ;;
>           --find | -find | -f)
>             shift
> -           command -v $1 ;;
> +           command -v $1 || exit 1 ;;

What is this conditional covering for?
