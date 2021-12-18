From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonInterpreters.pypy{}_prebuilt: 7.3.3 -> 7.3.7
Date: Sat, 18 Dec 2021 16:20:48 +0000
Message-ID: <151211.rc771841179@nixpkgs.nixlore.dev>
In-Reply-To: <151211.patch.bc8d59274ebb@nixpkgs.nixlore.dev>
References: <151211@nixpkgs.nixlore.dev> <151211.patch.bc8d59274ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151211#discussion_r771841179
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
> @@ -84,13 +85,16 @@ in with passthru; stdenv.mkDerivation {
> [...]
> +    find ./lib -name "*.so" -exec patchelf --remove-needed libncursesw.so.6 --replace-needed libtinfow.so.6 libncursesw.so.6 {} \;
> +    find ./lib -name "*.so" -exec patchelf --set-rpath ${lib.makeLibraryPath deps}:$out/lib {} \;
>  
>      echo "Removing bytecode"
>      find . -name "__pycache__" -type d -depth -exec rm -rf {} \;
>      popd
>  
> +

remove
