From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr_3: 3.1.10 -> 3.2.0
Date: Tue, 12 Sep 2023 21:34:05 +0000
Message-ID: <254764.rc1323602732@nixpkgs.nixlore.dev>
In-Reply-To: <254764.patch.43844345ed53@nixpkgs.nixlore.dev>
References: <254764@nixpkgs.nixlore.dev> <254764.patch.43844345ed53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254764#discussion_r1323602732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "dev" "out" "doc" ];
>  
> +  patches =
> +    # Disable broken test on musl libc
> +    # https://github.com/AcademySoftwareFoundation/openexr/issues/1556
> +    lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch
> +  ;

We shouldn't do conditional patches if avoidable and instead disable the test in preCheck if possible.
