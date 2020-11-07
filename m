From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:26:24 +0000
Message-ID: <103050.rc519089681@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.9f20bdc582f7@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.9f20bdc582f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519089681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmCalClock.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmCalClock.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postUnpack = "sourceRoot=\${sourceRoot}/${pname}/Src";
> +
> +  preBuild = ''
> +    makeFlagsArray+=( 
> +      CC="cc"
> +      INCDIR="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
> +      LIBDIR="-I${libX11}/lib -I${libXext}/lib -I${libXpm}/lib" )

```suggestion
    makeFlagsArray+=( 
      CC="cc"
      INCDIR="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
      LIBDIR="-I${libX11}/lib -I${libXext}/lib -I${libXpm}/lib"
    )
```
