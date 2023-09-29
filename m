From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 29 Sep 2023 16:34:04 +0000
Message-ID: <257780.rc1341583769@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1340895423@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1340895423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1341583769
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

To test, just try `nix-instantiate --expr 'with import <nixpkgs> {}; blender.override { inherit stdenv; }'`
