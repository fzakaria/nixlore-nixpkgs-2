From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-git: add tests and make flags
Date: Sat, 10 Sep 2022 03:54:17 +0000
Message-ID: <189422.rc967577768@nixpkgs.nixlore.dev>
In-Reply-To: <189422.rc962313672@nixpkgs.nixlore.dev>
References: <189422@nixpkgs.nixlore.dev> <189422.rc962313672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189422#discussion_r967577768
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -34,9 +29,16 @@ stdenv.mkDerivation rec {
> [...]
>    ];
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
>  
>    enableParallelBuilding = true;
>  
> +  # Skipping proxy tests since it requires network access.
> +  postPatch = ''

Done.
