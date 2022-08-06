From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Sat, 06 Aug 2022 22:18:13 +0000
Message-ID: <185173.rc939580763@nixpkgs.nixlore.dev>
In-Reply-To: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.patch.301f549df961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r939580763
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,26 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  cmakeFlags = ["-DBUILD_TESTS=yes"];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +  echo "================= Running built tests ================="
> +  set -x

This `set -x`/`set +x` should be the other way around here. On the other hand, why not let a test just fail?
