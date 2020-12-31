From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 17:22:07 +0000
Message-ID: <108022.rc550576280@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550576280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/posterazor/default.nix b/pkgs/applications/misc/posterazor/default.nix
> @@ -10,8 +10,8 @@ stdenv.mkDerivation {
>  
>    hardeningDisable = [ "format" ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ cmake unzip libXpm fltk13 freeimage ];
> +  nativeBuildInputs = [ cmake pkg-config unzip ];

```
at: (13:31) in file: /home/jon/.cache/nixpkgs-review/pr-108022/nixpkgs/pkgs/applications/misc/posterazor/default.nix

    12|
    13|   nativeBuildInputs = [ cmake pkg-config unzip ];
      |                               ^
    14|   buildInputs = [ libXpm fltk13 freeimage ];

undefined variable 'pkg-config'
```
