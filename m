From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xquartz, xorg.xorgserver: Fix broken xquartz package
Date: Tue, 02 May 2023 19:50:06 +0000
Message-ID: <228272.rc1182986725@nixpkgs.nixlore.dev>
In-Reply-To: <228272.rc1181382554@nixpkgs.nixlore.dev>
References: <228272@nixpkgs.nixlore.dev> <228272.rc1181382554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228272#discussion_r1182986725
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -763,8 +763,15 @@ self: super:
> [...]
>            })
> +          ./darwin/bundle_main.patch
> +          ./darwin/stub.patch
>          ];
>  
> +        postPatch = attrs.postPatch + ''
> +          substituteInPlace hw/xquartz/mach-startup/stub.c \
> +            --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"

Instead of doing

```nix
patches = [
  ./darwin/stub.patch
];
```
You can put something like

```nix
patches = [
  (substituteAll {
    src = ./darwin/stub.patch;
    XQUARTZ_APP = "${placeholder "out"}/Applications/XQuartz.app";
  })
];
```
