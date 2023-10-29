From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 00:10:14 +0000
Message-ID: <257780.rc1375337353@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375334561@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375334561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375337353
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,51 @@
> [...]
> -  # found. See the explanation in libglvnd.
> -  postFixup = lib.optionalString cudaSupport ''
> -    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> -      isELF "$program" || continue
> -      addOpenGLRunpath "$program"
> -    done
> -  '';
> +        withPackages = f: let packages = f value.python.pkgs; in buildEnv.override { blender = value; extraModules = packages; };

I'm confused, you mean that is wouldn't respect the override?
