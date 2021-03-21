From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: fixing x11 and gl disabling
Date: Sun, 21 Mar 2021 23:29:08 +0000
Message-ID: <116295.rc598356140@nixpkgs.nixlore.dev>
In-Reply-To: <116295.patch.14d0f16fde95@nixpkgs.nixlore.dev>
References: <116295@nixpkgs.nixlore.dev> <116295.patch.14d0f16fde95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116295#discussion_r598356140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -48,9 +48,12 @@ in stdenv.mkDerivation rec {
>    # Use shared libraries to decrease size
>    buildFlags = [ "shared" ];
>  
> -  makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ];
> +  makeFlags = [ "prefix=$(out)" "USE_SYSTEM_LIBS=yes" ]
> +              ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
> +              ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];

```suggestion
    ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
    ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
```
