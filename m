From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: Add glib to nativeBuildInputs
Date: Tue, 01 Sep 2020 21:45:27 +0000
Message-ID: <96911.rc481449884@nixpkgs.nixlore.dev>
In-Reply-To: <96911.patch.7332051e27ae@nixpkgs.nixlore.dev>
References: <96911@nixpkgs.nixlore.dev> <96911.patch.7332051e27ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96911#discussion_r481449884
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibmm/default.nix b/pkgs/development/libraries/glibmm/default.nix
> @@ -11,7 +11,10 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig gnum4 ];
> +
> +  #  While compiling, glibmm tries to execute glib-compile-schemas, which
> +  #  requires glib to be in the nativeBuildInputs for cross-platform builds.
> +  nativeBuildInputs = [ pkgconfig gnum4 glib ];

This is too verbose and non-local for my taste, something like this would be better IMO:

```suggestion
  nativeBuildInputs = [
    pkgconfig
    gnum4
    glib #  for glib-compile-schemas
  ];
```
