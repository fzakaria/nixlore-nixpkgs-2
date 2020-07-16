From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.WWWCurl: fix build
Date: Thu, 16 Jul 2020 03:22:27 +0000
Message-ID: <93185.rc455486452@nixpkgs.nixlore.dev>
In-Reply-To: <93185.rc455443407@nixpkgs.nixlore.dev>
References: <93185@nixpkgs.nixlore.dev> <93185.rc455443407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93185#discussion_r455486452
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21324,16 +21324,16 @@ let
> [...]
> +    patches = [
> +      (fetchpatch {
> +        url = "https://aur.archlinux.org/cgit/aur.git/plain/curl-7.71.0.patch?h=perl-www-curl&id=261d84887d736cc097abef61164339216fb79180";
> +        sha256 = "1hiw5lkflfa93z5d6k8fnnml0r08c653bbvvb8zx6gcrlbrdalfs";
> +        name = "WWWCurl-curl-7.71.0.patch";
> +      })
> +    ];
> +    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-Wno-return-type";

I see rest of pkgs/top-level/perl-packages.nix uses NIX_CFLAGS_*. I thought perl respected CFLAGS, but I guess I was wrong.
