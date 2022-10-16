From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gptfdisk: fix runtime problems with popt 1.19
Date: Sun, 16 Oct 2022 15:13:14 +0000
Message-ID: <196259.rc996454601@nixpkgs.nixlore.dev>
In-Reply-To: <196259.patch.108dee1e3ab4@nixpkgs.nixlore.dev>
References: <196259@nixpkgs.nixlore.dev> <196259.patch.108dee1e3ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196259#discussion_r996454601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gptfdisk/default.nix b/pkgs/tools/system/gptfdisk/default.nix
> @@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [
> +    # issues with popt 1.19 (from upstream but not yet released):
> +    # https://sourceforge.net/p/gptfdisk/code/ci/5d5e76d369a412bfb3d2cebb5fc0a7509cef878d/
> +    # https://github.com/rpm-software-management/popt/issues/80
> +    ./popt-1-19.patch
> +

It would be better to use `fetchpatch` here if this wasn't sourceforge, yuck.
