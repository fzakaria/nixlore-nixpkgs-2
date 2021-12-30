From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnacl: fix build on 32-bit platforms
Date: Thu, 30 Dec 2021 21:43:41 +0000
Message-ID: <152749.rc776873866@nixpkgs.nixlore.dev>
In-Reply-To: <152749.rc776833117@nixpkgs.nixlore.dev>
References: <152749@nixpkgs.nixlore.dev> <152749.rc776833117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152749#discussion_r776873866
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnacl/default.nix b/pkgs/development/python-modules/libnacl/default.nix
> @@ -17,6 +18,15 @@ buildPythonPackage rec {
>      sha256 = "sha256-nttR9PQimhqd2pByJ5IJzJ4RmSI4y7lcX7a7jcK+vqc=";
>    };
>  
> +  patches = [
> +    # Fixes build on 32-bit platforms
> +    (fetchpatch {
> +      name = "fix-crypto_kdf_derive_from_key-32bit.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/saltstack/libnacl/pull/130.diff";

@marsam Thanks, updated the PR.
