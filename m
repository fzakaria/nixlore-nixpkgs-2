From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Wed, 26 Apr 2023 16:00:26 +0000
Message-ID: <227383.rc1178093451@nixpkgs.nixlore.dev>
In-Reply-To: <227383.patch.9472021ccd1d@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev> <227383.patch.9472021ccd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#discussion_r1178093451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation {
>    inherit patches;
>  
>    strictDeps = true;
> +  # Note: isl is used very early in the bootstrap process, so including
> +  # autoreconfHook here as a dependency triggers a lot of extra builds.
> +  # So we include it only where needed (old autoconf did not understand RiscV)
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24" [ autoreconfHook ];

The conditional needs parentheses, as noticed by OfBorg.
