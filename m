From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Wed, 25 Nov 2020 17:30:39 +0000
Message-ID: <104848.rc530540056@nixpkgs.nixlore.dev>
In-Reply-To: <104848.rc530336391@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.rc530336391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r530540056
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stellarsolver/default.nix b/pkgs/development/libraries/stellarsolver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    qtbase
> +    cfitsio
> +    gsl
> +    wcslib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTER=off"

Its off by default in CMakeLists.txt upstream, my latest commit makes it an option (withTester) that can be passed to the derivation, defaulting to off. I tested it both on and off and it checks out.
As for what it does, it builds a Qt program that utilizes the underlying library. Its mostly for test purposes since stellarsolver is mainly intended as a library for indi clients like kstars/phd/stellarium to use, hence why I erred on the side of disabling it.
