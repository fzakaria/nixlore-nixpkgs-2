From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LWP: 6.49 -> 6.67
Date: Fri, 22 Jul 2022 11:38:56 +0000
Message-ID: <182457.rc927567959@nixpkgs.nixlore.dev>
In-Reply-To: <182457.patch.a98d434e5ecd@nixpkgs.nixlore.dev>
References: <182457@nixpkgs.nixlore.dev> <182457.patch.a98d434e5ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182457#discussion_r927567959
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13045,7 +13045,10 @@ let
>        description = "The World-Wide Web library for Perl";
>        license = with licenses; [ artistic1 gpl1Plus ];
>      };
> -    buildInputs = [ TestFatal TestNeeds TestRequiresInternet ];
> +    buildInputs = [ TestFatal TestNeeds TestRequiresInternet ]
> +      # cross-compilation: avoid test dependency HTTPDaemon if we're cross
> +      # compiling. perl-cross miniperl isn't able to build it.
> +      ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ HTTPDaemon ];

Why not just use `checkInputs`?
