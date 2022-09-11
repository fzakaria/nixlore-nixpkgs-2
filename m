From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] latte-integrale: init at 1.7.6
Date: Sun, 11 Sep 2022 15:20:20 +0000
Message-ID: <190683.rc967845679@nixpkgs.nixlore.dev>
In-Reply-To: <190683.rc967686308@nixpkgs.nixlore.dev>
References: <190683@nixpkgs.nixlore.dev> <190683.rc967686308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190683#discussion_r967845679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/latte-integrale/default.nix b/pkgs/development/libraries/science/math/latte-integrale/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    let
> +      inherit (finalAttrs) version;
> +      tag = "version_${lib.replaceStrings ["."] ["_"] version}";
> +    in
> +    fetchurl {
> +      url = "https://github.com/latte-int/latte/releases/download/${tag}/latte-int-${version}.tar.gz";
> +      sha256 = "sha256-AGwQ6+XVv9ybFZy6YmSkQyhh/nY84F/oIWJKt9P8IXA=";
> +    };

It will not overwrite src and still use the source corresponding to the old hash like it should which makes finalAttrs here a bit pointless.

And no I don't have a link because I don't know what to search for and how to find it in GitHubs terrible search experience.
