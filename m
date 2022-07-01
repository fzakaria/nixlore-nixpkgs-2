From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Fri, 01 Jul 2022 12:23:41 +0000
Message-ID: <178171.rc911914913@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc903701940@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc903701940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r911914913
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -227,6 +216,45 @@ qtModule rec {
> [...]
> +        $ninjaFlags "''${ninjaFlagsArray[@]}"
> +    )
> +
> +    # honor NIX_BUILD_CORES in recursive ninja calls
> +    export NINJAFLAGS="''${flagsArray[@]}"
> +    echo "preConfigure: setting NINJAFLAGS: $NINJAFLAGS"
> +  '';
> +  */

I think building is better than being well behaved. This build break blocks quite a few packages. qtwebengine is expensive to build but it isn't *that* bad.
