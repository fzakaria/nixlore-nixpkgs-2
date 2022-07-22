From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LWP: 6.49 -> 6.67
Date: Fri, 22 Jul 2022 12:12:24 +0000
Message-ID: <182457.rc927590790@nixpkgs.nixlore.dev>
In-Reply-To: <182457.rc927567959@nixpkgs.nixlore.dev>
References: <182457@nixpkgs.nixlore.dev> <182457.rc927567959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182457#discussion_r927590790
X-GitHub-Login: stigtsp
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

That's a good question: The convention in perl-packages.nix has always been to include test and build dependencies in `buildInputs`, I'm not quite sure why. I'll update this PR, and think it's a good point to work on the tools clean up the file a bit more with that in mind.

PS: In the case of `LWP` it's listed under `build_requires` in [META.yml](https://metacpan.org/release/OALDERS/libwww-perl-6.67/source/META.yml) and under `prereqs.test.requires` in [META.json](https://metacpan.org/release/OALDERS/libwww-perl-6.67/source/META.json).
