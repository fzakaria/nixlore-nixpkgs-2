From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 27 Oct 2023 07:32:51 +0000
Message-ID: <257780.rc1374180464@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1372777508@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1372777508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1374180464
X-GitHub-Login: the-furry-hubofeverything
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

Results in build failure 

```
Builder called die: Cannot wrap '/1qgr252wjqadgkdd2sp04r4fqlrjzadd6mmcl50qjrd6mk3pil4pbin/blender' because it is not an executable file
```
