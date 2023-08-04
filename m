From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl-window: 2.4.2 -> 2.4.4
Date: Fri, 04 Aug 2023 16:45:51 +0000
Message-ID: <245046.rc1284647118@nixpkgs.nixlore.dev>
In-Reply-To: <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
References: <245046@nixpkgs.nixlore.dev> <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245046#discussion_r1284647118
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
> @@ -28,11 +29,14 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [ "moderngl_window" ];
> +
>    meta = with lib; {
>      homepage = "https://github.com/moderngl/moderngl_window";
>      description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
>      license = licenses.mit;
> -    platforms = platforms.linux; # should be mesaPlatforms, darwin build breaks.
> +    broken = stdenv.isDarwin; # darwin build breaks

```suggestion
    broken = stdenvNoCC.isDarwin; # Why the darwin build fails. 
```

I don't have a Darwin machine so I cant test it.
