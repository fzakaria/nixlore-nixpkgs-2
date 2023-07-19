From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: fix cmake config install path for headers
Date: Wed, 19 Jul 2023 17:47:39 +0000
Message-ID: <235850.rc1268439072@nixpkgs.nixlore.dev>
In-Reply-To: <235850.patch.308908c48352@nixpkgs.nixlore.dev>
References: <235850@nixpkgs.nixlore.dev> <235850.patch.308908c48352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235850#discussion_r1268439072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  patches = [
> +    # Fix header path including prefix twice.
> +    # https://github.com/osqp/osqp/pull/481
> +    ./fix-cmake-header-path.diff

We should fetchpatch https://github.com/osqp/osqp/commit/e9dd8ed1b2943733010307cf3671ddde0e9a5ba6.patch
