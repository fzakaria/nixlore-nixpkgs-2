From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Fri, 10 Nov 2023 00:23:13 +0000
Message-ID: <259774.rc1388727474@nixpkgs.nixlore.dev>
In-Reply-To: <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev> <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#discussion_r1388727474
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
> @@ -12,36 +12,40 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-+N7yhp/To5Ic9Zejc/ge37kkdPdQC5h5a1FqIPRDtLQ=";
>    };
>  
>    patches = [ ./nocontent.patch ];
>  
> -  buildInputs = [ libGL SDL2 zlib glew glfw openal libvorbis libopenmpt xorg.libSM xorg.libICE xorg.libXext ];
> +  buildInputs = [ glew glfw libGL libopenmpt libvorbis openal SDL2 xorg.libICE xorg.libSM xorg.libXext zlib ];

I think if the graphics backend of choice is selectable at build-time now, then only pulling in the dependencies for the selected backend makes sense?

```suggestion
  buildInputs = [
    # common stuff used by all backends
  ] ++ lib.optionals (graphicsLibrary == "GLFW") [
    # glfw-only stuff, i.e. glfw
  ] ++ lib.optionals (graphicsLibrary == "SDL2") [
    # SDL-only stuff, i.e. SDL2
  ];
```
