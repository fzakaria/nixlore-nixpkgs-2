From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Sun, 17 Oct 2021 12:02:23 +0000
Message-ID: <141942.rc730404085@nixpkgs.nixlore.dev>
In-Reply-To: <141942.patch.eefdd9ffb29f@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev> <141942.patch.eefdd9ffb29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#discussion_r730404085
X-GitHub-Login: Atemu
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
> +      '';
> +

I'd prefer a comment here explaining why this is necessary
