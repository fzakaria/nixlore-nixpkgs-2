From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Wed, 30 Nov 2022 18:35:44 +0000
Message-ID: <182250.rc1036319409@nixpkgs.nixlore.dev>
In-Reply-To: <182250.patch.41877098f3ac@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev> <182250.patch.41877098f3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#discussion_r1036319409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -691,10 +691,20 @@ with pkgs;
> [...]
> -      tests = pkgs.tests.fetchpatch;
> -    };
> +  fetchpatch = callPackage ../build-support/fetchpatch {
> +    # 0.3.4 would change hashes: https://github.com/NixOS/nixpkgs/issues/25154
> +    patchutils = buildPackages.patchutils_0_3_3;
> +  } // {
> +    tests = pkgs.tests.fetchpatch;
> +    version = 1;

Since fetchurl now support pname+version we could set this via that but not super important.
