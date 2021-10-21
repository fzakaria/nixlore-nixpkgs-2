From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 19:29:51 +0000
Message-ID: <142371.rc733986220@nixpkgs.nixlore.dev>
In-Reply-To: <142371@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733986220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender-alpha/default.nix b/pkgs/applications/misc/blender-alpha/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR -I${python}/include/${python.libPrefix}";
> +
> +  # Since some dependencies are built with gcc 6, we need gcc 6's
> +  # libstdc++ in our RPATH. Sigh.
> +  NIX_LDFLAGS = optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
> +
> +  blenderExecutable =
> +    placeholder "out" + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");

```suggestion
  blenderExecutable = placeholder "out" + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");
```
