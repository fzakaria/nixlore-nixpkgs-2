From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Sun, 12 Mar 2023 21:05:42 +0000
Message-ID: <215937.rc1133322529@nixpkgs.nixlore.dev>
In-Reply-To: <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1133322529
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    directx-shader-compiler
> +    libGLU
> +    openal
> +    SDL2
> +    vulkan-headers
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
  ];
  
  buildInputs = [
    directx-shader-compiler
    libGLU
    openal
    SDL2
    vulkan-headers
  ];
```

I think most of these are `buildInputs` rather than `nativeBuildInputs`. You can try building with `strictDeps = true` if you want to have Nix tell you when one is in the wrong input
