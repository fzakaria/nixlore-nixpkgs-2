From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Sun, 17 Oct 2021 15:16:04 +0000
Message-ID: <141942.rc730431365@nixpkgs.nixlore.dev>
In-Reply-To: <141942.rc730409895@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev> <141942.rc730409895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#discussion_r730431365
X-GitHub-Login: alyssais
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

[Yes.](https://github.com/NixOS/nixpkgs/blob/091567a3363b1999bb9216e5779c827592db651c/pkgs/stdenv/generic/setup.sh#L662)
