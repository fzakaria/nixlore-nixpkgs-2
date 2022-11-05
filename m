From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:40:30 +0000
Message-ID: <189977.rc1014730010@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014355762@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014355762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014730010
X-GitHub-Login: stephank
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

This is maybe because the `xcrun` script does not have `set -e`, but when the command is not found, it'd still 'exit 0' with no output. This was a problem somewhere (swiftpm or swift-driver, not sure from memory).
