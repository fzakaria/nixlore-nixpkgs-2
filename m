From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Thu, 01 Oct 2020 21:29:58 +0000
Message-ID: <89674.rc498522813@nixpkgs.nixlore.dev>
In-Reply-To: <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r498522813
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -10,7 +10,7 @@
>  { stdenv, lib, fetchFromGitHub,
>    # Main build tools
>    pkgconfig, autoconf, automake, libtool, m4, lzma, python3,
> -  numactl,
> +  numactl ? null,

This serves no purpose as `numactl` is always defined: https://github.com/NixOS/nixpkgs/blob/e6ec27be9808ae6e661e500e9bc31f959ac449bc/pkgs/top-level/all-packages.nix#L18268
