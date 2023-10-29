From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 01:22:38 +0000
Message-ID: <257780.rc1375352561@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375334561@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375334561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375352561
X-GitHub-Login: SomeoneSerge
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

You could maybe just move this definition to `derivation.nix` and use `finalAttrs` instead of `blender`
