From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xquartz, xorg.xorgserver: Fix broken xquartz package
Date: Mon, 01 May 2023 04:24:28 +0000
Message-ID: <228272.rc1181382554@nixpkgs.nixlore.dev>
In-Reply-To: <228272.patch.65601cbb2155@nixpkgs.nixlore.dev>
References: <228272@nixpkgs.nixlore.dev> <228272.patch.65601cbb2155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228272#discussion_r1181382554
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

I guess it's nicer to do this in `patches` using `substituteAll`.
