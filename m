From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Thu, 01 Dec 2022 01:27:07 +0000
Message-ID: <182250.rc1036604780@nixpkgs.nixlore.dev>
In-Reply-To: <182250.rc1036319409@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev> <182250.rc1036319409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#discussion_r1036604780
X-GitHub-Login: roberth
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

That'd be on the result of fetchpatch, whereas the test needs it to have a version for the function itself.
I think having the version on the result (derivation) would be confusing. (Why does my patch have a version I didn't specify?)
