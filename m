From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 28 Oct 2023 23:36:11 +0000
Message-ID: <257780.rc1375334561@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375334561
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

I suspect that if one defines

```nix
anotherBlender = oldBlender.override { ... };
wrapped = anotherBlender.withPackages (ps: [ ... ]);
```

...then `wrapper.nix` might actually be called with `blender = oldBlender`, instead of `blender = anotherBlender`
