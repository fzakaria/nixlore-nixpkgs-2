From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ctypes: 0.17.1 -> 0.18.0
Date: Mon, 08 Mar 2021 07:26:10 +0000
Message-ID: <115290.rc589215603@nixpkgs.nixlore.dev>
In-Reply-To: <115290.patch.16377dbd826f@nixpkgs.nixlore.dev>
References: <115290@nixpkgs.nixlore.dev> <115290.patch.16377dbd826f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115290#discussion_r589215603
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbap/default.nix b/pkgs/development/libraries/libbap/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation {
>      sha256 = "0m4spva3z6fgbwlg4zq53l5p227dic893q2qq65pvzxyf7k7nmil";
>    };
>  
> +  postPatch = ''
> +    sed -i 's/-linkpkg/-thread -linkpkg/g' Makefile.in

What about using `substituteInPlace`?
