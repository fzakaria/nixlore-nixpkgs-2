From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: use system botan
Date: Sat, 27 May 2023 14:23:41 +0000
Message-ID: <234220.rc1208013807@nixpkgs.nixlore.dev>
In-Reply-To: <234220.rc1207248423@nixpkgs.nixlore.dev>
References: <234220@nixpkgs.nixlore.dev> <234220.rc1207248423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234220#discussion_r1208013807
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -38,8 +39,20 @@ stdenv.mkDerivation {
> [...]
>      qtwebsockets
>      qt5compat
> +    botan2
>    ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
>  
> +  postPatch = ''
> +    substituteInPlace ./libraries/botan/botan.pri \
> +      --replace "PKGCONFIG += botan-2" ""

`pkg-config` is provided by default in stdenv，You need add `pkg-config` to `nativeBuildInputs`
