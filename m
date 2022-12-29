From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 17:59:57 +0000
Message-ID: <177578.rc1059085274@nixpkgs.nixlore.dev>
In-Reply-To: <177578.patch.e138e656c7c3@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.patch.e138e656c7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1059085274
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
> @@ -1,108 +1,135 @@
> [...]
> -    libGLU
> -    zlib
> +    udev
>      yasm
> +    zlib
>    ];
>  
> -  patches = [ ./pkg_config_additions.patch ./dont_clobber_environment.patch ];

As winter said, SCons still has a default set of env vars we might want to override. WITH THAT SAID, SCons being build time only, it would be interesting to see what fails, if anything.

I don't think this patch is required at all myself if everything seems to work on the CI, assuming it has been tested with sandbox on and off and on macOS.
YMMV obviously but keeping a patch is also a maintenance burden, especially if it's useless, so probably a good idea to figure out whether it does anything to hinder the build system at all.
