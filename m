From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 27 Oct 2023 05:13:51 +0000
Message-ID: <257780.rc1374080201@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1372771411@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1372771411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1374080201
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +, runCommand
> +, version, hashes, isLTS, pythonPackages, withPackages, xvfb-run
> +}:
> +
> +let
> +  python = pythonPackages.python;
> +  optix = fetchzip {
> +    # url taken from the archlinux blender PKGBUILD

Arch also has updated to Optix 7.6. I don't understand the differences between the versions, but Blender build instructions currently states to use 7.3, so I'm leaving it as 7.3.
