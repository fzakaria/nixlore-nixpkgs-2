From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrlichtmt: init at 1.9.0mt4; minetest: use irrlichtmt, add deprecation warning aliases for _4
Date: Tue, 05 Apr 2022 20:32:41 +0000
Message-ID: <157623.rc843238359@nixpkgs.nixlore.dev>
In-Reply-To: <157623.rc842356611@nixpkgs.nixlore.dev>
References: <157623@nixpkgs.nixlore.dev> <157623.rc842356611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157623#discussion_r843238359
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irrlichtmt/default.nix b/pkgs/development/libraries/irrlichtmt/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  # https://github.com/minetest/minetest/pull/10729
> +  postPatch = lib.optionalString withTouchSupport ''
> +    substituteInPlace include/IrrCompileConfig.h \
> +      --replace '//#define _IRR_LINUX_X11_XINPUT2_' '#define _IRR_LINUX_X11_XINPUT2_'

Upstream doesn't have a Cmake option for this, and [the build script](https://gist.github.com/TheBrokenRail/d1ef86d115fa8012cff13af350c5fdfd) from [the PR](https://github.com/minetest/minetest/pull/10729) that enabled touch in Minetest pretty much does this.
