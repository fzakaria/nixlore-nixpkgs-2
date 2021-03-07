From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Sun, 07 Mar 2021 01:19:21 +0000
Message-ID: <114065.rc588954905@nixpkgs.nixlore.dev>
In-Reply-To: <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r588954905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13711,16 +13711,36 @@ let
> [...]
> +    preBuild = ''
> +      # This module needs the deprecated Mojo::IOLoop::Delay
> +      substituteInPlace lib/Mojo/IOLoop/ForkCall.pm \
> +        --replace "use Mojo::IOLoop;" "use Mojo::IOLoop; use Mojo::IOLoop::Delay;"
> +    '';
>      meta = {
> -      description = "Run blocking functions asynchronously by forking";
> +      description = "Run blocking functions asynchronously by forking (deprecated)";

homepage and maintainers is missing.
