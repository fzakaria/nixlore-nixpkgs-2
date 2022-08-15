From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-frog: propagate `gi` for pygobject
Date: Mon, 15 Aug 2022 15:23:00 +0000
Message-ID: <186056.rc945869395@nixpkgs.nixlore.dev>
In-Reply-To: <186056.rc945648028@nixpkgs.nixlore.dev>
References: <186056@nixpkgs.nixlore.dev> <186056.rc945648028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186056#discussion_r945869395
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-frog/default.nix b/pkgs/applications/misc/gnome-frog/default.nix
> @@ -53,9 +53,12 @@ python3Packages.buildPythonApplication rec {
>      wrapGAppsHook4
>    ];
>  
> +  propagatedNativeBuildInputs = [

At the time of creating this PR, it failed to be built since `pygobject` did not seem to be working properly. I found #184015 and applied the same fix.

It seems to be working now as of the latest revision (31abe91f5606459f24d04135f5fc47d7d851b348). I also tested to build `mopidy` package with `gobject-introspection` as `nativeBuildInputs` and it also built successfully. Seems like the root issue has been fixed. Thank you for reviewing it.
