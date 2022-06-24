From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Fri, 24 Jun 2022 10:13:13 +0000
Message-ID: <178807.rc905925332@nixpkgs.nixlore.dev>
In-Reply-To: <178807.rc905881951@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.rc905881951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r905925332
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -1,20 +1,12 @@
> [...]
> -
> -    patches = [
> -      # Patch added by the mamba team
> -      (fetchpatch {
> -        url = "https://raw.githubusercontent.com/mamba-org/boa-forge/20530f80e2e15012078d058803b6e2c75ed54224/libsolv/conda_variant_priorization.patch";
> -        sha256 = "1iic0yx7h8s662hi2jqx68w5kpyrab4fr017vxd4wyxb6wyk35dd";
> -      })
> -    ];

The patch is still there in master : https://github.com/mamba-org/boa-forge/blob/master/libsolv/conda_variant_priorization.patch
Commit message doesn't say much https://github.com/mamba-org/boa-forge/commit/20530f80e2e15012078d058803b6e2c75ed54224 :roll_eyes: 

If it doesn't break the build let's keep this patch, if only just to keep parity with the official binaries of micromamba.
