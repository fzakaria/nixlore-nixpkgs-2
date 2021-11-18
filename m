From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kristall: fix build on darwin
Date: Thu, 18 Nov 2021 21:49:18 +0000
Message-ID: <146531.rc752651265@nixpkgs.nixlore.dev>
In-Reply-To: <146531.patch.e40599d46b5e@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev> <146531.patch.e40599d46b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531#discussion_r752651265
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
> @@ -1,31 +1,44 @@
> [...]
>    };
> 
> -  buildInputs = [ qtbase qtmultimedia ];
> +  postPatch = lib.optionalString stdenv.cc.isClang ''
> +    sed -i '1i #include <errno.h>' src/browsertab.cpp
> +  '';
> +
> +  nativeBuildInputs = [ qmake ];

```suggestion
  nativeBuildInputs = [ wrapQtAppsHook qmake ];
```
