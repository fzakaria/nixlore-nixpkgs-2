From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Sat, 17 Jul 2021 20:59:07 +0000
Message-ID: <129574.rc671743082@nixpkgs.nixlore.dev>
In-Reply-To: <129574.patch.2c2e1db91db4@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev> <129574.patch.2c2e1db91db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#discussion_r671743082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14591,6 +14591,18 @@ in
> [...]
> +    patches = (drv.patches or []) ++ [
> +      # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
> +      (pkgs.fetchpatch {
> +        url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
> +        sha256 = "sha256-JvnWVTlkltmQUs/0qApv/LPZ690UX1/2hEP+LYRwKbI=";
> +      })
> +    ];
> +  });

I am not sure if we want this in the top-level. Why not move it into the nix file?
