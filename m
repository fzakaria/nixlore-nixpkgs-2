From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 29 Sep 2023 04:56:22 +0000
Message-ID: <257780.rc1340895423@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1340895423
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30874,15 +30874,23 @@ with pkgs;
> [...]
> +    blender3_3
> +    blender3_6
> +    blender
> +    blender-lts
> +  ;
> +
> +  inherit (callPackages ../applications/misc/blender { hipSupport = true; })
> +    blender3_3-hip

If I'm not mistaken, this pattern breaks `blender.override`.
