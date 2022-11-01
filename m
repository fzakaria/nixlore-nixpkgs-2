From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel: fix build on aarch64-darwin
Date: Tue, 01 Nov 2022 17:31:48 +0000
Message-ID: <198947.rc1010710773@nixpkgs.nixlore.dev>
In-Reply-To: <198947.rc1010608370@nixpkgs.nixlore.dev>
References: <198947@nixpkgs.nixlore.dev> <198947.rc1010608370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198947#discussion_r1010710773
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/apfel/default.nix b/pkgs/development/libraries/physics/apfel/default.nix
> @@ -11,15 +20,31 @@ stdenv.mkDerivation rec {
> [...]
> +    lhapdf
> +    swig
> +    python3
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPYTHON_SITE_PACKAGES=${placeholder "out"}/lib/${python3.libPrefix}/site-packages"

I redid the commit, and now it suffices to introduce `autoreconfHook`. The problem is just that the configured scripts were not working on aarch64-darwin.
