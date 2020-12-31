From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 17:00:21 +0000
Message-ID: <108022.rc550559481@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550559481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mygui/default.nix b/pkgs/development/libraries/mygui/default.nix
> @@ -16,7 +16,7 @@ in stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ make pkg-config ];
>    buildInputs = [ libX11 unzip cmake ois freetype libuuid boost ]

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
  buildInputs = [ libX11 unzip ois freetype libuuid boost ]
```
