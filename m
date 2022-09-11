From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] latte-integrale: init at 1.7.6
Date: Sun, 11 Sep 2022 16:16:03 +0000
Message-ID: <190683.rc967852951@nixpkgs.nixlore.dev>
In-Reply-To: <190683.rc967686308@nixpkgs.nixlore.dev>
References: <190683@nixpkgs.nixlore.dev> <190683.rc967686308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190683#discussion_r967852951
X-GitHub-Login: amesgen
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

I think you can overwrite `src` (it later fails to compile, but that is besides the point):
```nix
{ pkgs ? import ./. { } }:

pkgs.latte-integrale.overrideAttrs (old: {
  version = "1.7.5";
  src = old.src.overrideAttrs (_: {
    outputHash = "sha256-czE58gZRjQog9C0eKAQovpAffSkYmyx4RTgsvVOJU94=";
  });
})
```

https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117268449

Either way, I have no strong opinion here; I just find `finalAttrs` conceptually a bit nicer :smiley:
