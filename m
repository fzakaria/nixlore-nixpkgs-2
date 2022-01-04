From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:09:41 +0000
Message-ID: <140669.rc778357719@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.1fd3769c6cb2@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.1fd3769c6cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778357719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/nspawn.nix b/pkgs/tools/security/sudo/nspawn.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +sudo.overrideAttrs ({ nativeBuildInputs ? [], configureFlags ? [], patches ? [], meta, ... }: {
> +  patches = patches ++ [
> +    (fetchpatch {
> +      url = "https://github.com/sudo-project/sudo/commit/4b365300a70900f000886729431be93dbbc323b0.patch";
> +      sha256 = "sha256-1CB2vBf5FIsDeTBllklcSdCHw59pKtixwGGALlsHScM=";
> +    })
> +  ];

I just merged the sudo upgrade https://github.com/NixOS/nixpkgs/pull/153281 which means we can drop this patch now. Maybe also the autoreconfHook below? I am not sure.
