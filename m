From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 19:05:30 +0000
Message-ID: <217428.rc1200923663@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200853450@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200853450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200923663
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -390,7 +390,9 @@ else let
>              "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}"
>            ];
>          in
> -          explicitFlags ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) crossFlags;
> +          explicitFlags
> +          ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) crossFlags
> +          ++ (stdenv.extraCmakeFlags or []) ;

I would prefer keeping the parens as it makes it more clear what is meant.
