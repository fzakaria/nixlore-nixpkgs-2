From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 13:31:18 +0000
Message-ID: <225051.rc1696971483@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1694559259@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1694559259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1696971483
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -307,12 +326,17 @@ let
> [...]
>  
> -    passthru = { inherit go goModules vendorHash; } // passthru;
> +    passthru = {
> +      inherit go;
> +      # Canonicallize `overrideModAttrs` as an attribute overlay.
> +      # `passthru.overrideModAttrs` will be overridden
> +      # when users want to override `goModules`.
> +      overrideModAttrs = toExtension overrideModAttrs;

If this function works well, I plan to move it into `lib.fixedPoints`, so I defined it separately.
