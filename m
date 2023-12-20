From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Wed, 20 Dec 2023 04:47:39 +0000
Message-ID: <257780.rc1432242471@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1431715984@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1431715984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1432242471
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
> @@ -0,0 +1,293 @@
> [...]
> +    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> +      isELF "$program" || continue
> +      addOpenGLRunpath "$program"
> +    done
> +  '';
> +
> +  passthru = {
> +    inherit python pythonPackages isLTS;

Re: https://github.com/NixOS/nixpkgs/pull/257780#pullrequestreview-1698491552

This was implemented over `python3.pkgs` as per #211340
