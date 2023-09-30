From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 30 Sep 2023 10:18:16 +0000
Message-ID: <257780.rc1341941163@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340895423@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340895423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1341941163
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

> No. There would need to be separate callPackages for each attribute.

Okay I've tested it, overrides should work. `callPackages` are created with each attribute in `default.nix`
