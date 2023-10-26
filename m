From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:22:40 +0000
Message-ID: <257780.rc1372777508@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372777508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR -I${python}/include/${python.libPrefix}";
> +
> +  # Since some dependencies are built with gcc 6, we need gcc 6's
> +  # libstdc++ in our RPATH. Sigh.
> +  NIX_LDFLAGS = lib.optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
> +
> +  blenderExecutable =
> +    placeholder "out" + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");

```suggestion
  blenderExecutable =
    placeholder "out/" + (if stdenv.isDarwin then "Applications/Blender.app/Contents/MacOS/Blender" else "bin/blender");
```
