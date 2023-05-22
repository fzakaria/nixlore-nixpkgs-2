From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 18:05:28 +0000
Message-ID: <217428.rc1200861862@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200861862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -89,10 +89,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  propagatedBuildInputs =
> +    if stdenv.isEmscripten
> +    then []
> +    else [
> +      libffi
> +      glib
> +    ];

```suggestion
  propagatedBuildInputs = lib.optionals (!stdenv.isEmscripten) [
    libffi
    glib
  ];
```
