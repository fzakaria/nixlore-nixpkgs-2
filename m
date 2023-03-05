From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katawa-shoujo: init at 1.3.1
Date: Sun, 05 Mar 2023 17:03:14 +0000
Message-ID: <214941.rc1125700891@nixpkgs.nixlore.dev>
In-Reply-To: <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
References: <214941@nixpkgs.nixlore.dev> <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214941#discussion_r1125700891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    libGLU
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = let
> +    gameArch = "${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}-${if stdenv.hostPlatform.isx86_64 then "x86_64" else "i686"}";

```suggestion
    gameArch = with stdenv.hostPlatform; "${if isDarwin then "darwin" else "linux"}-${if isx86_64 then "x86_64" else "i686"}";
```
