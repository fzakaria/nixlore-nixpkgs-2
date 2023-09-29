From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 29 Sep 2023 06:07:26 +0000
Message-ID: <257780.rc1340933404@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340895423@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340895423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1340933404
X-GitHub-Login: the-furry-hubofeverything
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

Changed to `inherit (recurseIntoAttrs`, would that do it? I don't know how to test for it.
