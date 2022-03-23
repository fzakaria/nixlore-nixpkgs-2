From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: Refactor desktop item
Date: Wed, 23 Mar 2022 03:31:20 +0000
Message-ID: <165117.rc832815347@nixpkgs.nixlore.dev>
In-Reply-To: <165117.patch.965c88134613@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev> <165117.patch.965c88134613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117#discussion_r832815347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -50,7 +52,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
>      ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs =
> +    [ pkg-config ] ++ lib.optional (enableGL || enableX11) copyDesktopItems;

```suggestion
  nativeBuildInputs = [ pkg-config ]
    ++ lib.optional (enableGL || enableX11) copyDesktopItems;
```
