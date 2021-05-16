From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsetroot: fix darwin build
Date: Sun, 16 May 2021 21:30:42 +0000
Message-ID: <123219.rc633142036@nixpkgs.nixlore.dev>
In-Reply-To: <123219.patch.b428d1477bdd@nixpkgs.nixlore.dev>
References: <123219@nixpkgs.nixlore.dev> <123219.patch.b428d1477bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123219#discussion_r633142036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/hsetroot/default.nix b/pkgs/tools/X11/hsetroot/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>      libXinerama
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

probably more accurate, just check if it's gcc
```suggestion
  postPatch = lib.optionalString (!stdenv.cc.isGNU) ''
```
