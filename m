From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Wed, 25 May 2022 18:51:42 +0000
Message-ID: <170545.rc882011258@nixpkgs.nixlore.dev>
In-Reply-To: <170545.rc881004566@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev> <170545.rc881004566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#discussion_r882011258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -80,21 +80,20 @@ buildPythonApplication rec {
> [...]
> -      sha256 = "sha256-1IGONSVCVo5SmLKw90eqxaI5Mwc764O1ur+aMsc7h94=";
> +      name = "increase-pty-lines.patch";
> +      url = "https://github.com/kovidgoyal/kitty/commit/eb84990f5a8edc458e04d24cc1cda05316d74ceb.patch";
> +      sha256 = "sha256-eOANfhGPMoN4FqxtIGDBu5X0O3RPLABDnL+LKqSLROI=";
>      })
> +    # Fix to ensure that files in tar files used by SSH kitten have write permissions.
> +    ./tarball-restore-write-permissions.patch
> +  ] ++ lib.optional stdenv.isDarwin [

If patches don't break other platforms we always want to apply them to prevent bit rotten and keep the code the same across platforms. It makes debugging and updating easier.
