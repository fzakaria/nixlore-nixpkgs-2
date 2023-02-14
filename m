From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 23:16:39 +0000
Message-ID: <215728.rc1106476036@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106442004@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106442004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106476036
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-8VpBPtFMSDr5Al72ckRxHjoM4vOCzMl52MlEYyG+MSs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  outputs = [ "bin" "lib" "dev" "out" ];
> +
> +  cmakeFlags = [
> +    # Triangle has unclear licensing situation

I think I'd just leave it for the moment, since I've also disabled a few other package options. I'm packaging GeoGram for Meshroom, and AFAIK Meshroom doesn't need Triangle.

Regarding the other options:
* If `GEOGRAM_WITH_LEGACY_NUMERICS` is enabled GeoGram will build its own version of ARPACK, CBLAS, CLAPACK, LIBF2C and SUPERLU, which seems wasteful. Everything still seems to work when turning it off, so I just did that.
* `GEOGRAM_WITH_LUA`: Same story, GeoGram will build its own Lua interpreter. Meshroom doesn't need it so I turned it off.
* `GEOGRAM_WITH_GRAPHICS`: Pulls in a vendored version GLFW (or a system version if another flag is set). Again, I'm not really sure what it's used for, but Meshroom works without it so I turned it off.

I figured it's a good idea to drop the compile time a little by disabling nonessential flags.
