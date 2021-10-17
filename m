From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Sun, 17 Oct 2021 12:45:35 +0000
Message-ID: <141942.rc730409895@nixpkgs.nixlore.dev>
In-Reply-To: <141942.patch.eefdd9ffb29f@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev> <141942.patch.eefdd9ffb29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#discussion_r730409895
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -140,6 +140,10 @@ let
>          "INSTALL_MOD_PATH=\${out}"
>        ];
>  
> +      postBuild = optionalString buildKernel ''
> +         find . -name "*.ko" -print0 | xargs -0 -P$NIX_BUILD_CORES strip --strip-debug

Is it guaranteed that `NIX_BUILD_CORES` will always be non-empty? Otherwise this might be better:
```suggestion
         find . -name "*.ko" -print0 | xargs -0 -P''${NIX_BUILD_CORES:-1} strip --strip-debug
```
