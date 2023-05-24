From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 24 May 2023 15:22:35 +0000
Message-ID: <217428.rc1204380168@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200853450@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200853450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1204380168
X-GitHub-Login: SuperSandro2000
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

I would trust deadnix. If it says they are optional, I would remove them.
