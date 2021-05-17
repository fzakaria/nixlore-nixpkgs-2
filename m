From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix darwin build
Date: Mon, 17 May 2021 06:00:29 +0000
Message-ID: <123286.rc633241256@nixpkgs.nixlore.dev>
In-Reply-To: <123286.rc633164668@nixpkgs.nixlore.dev>
References: <123286@nixpkgs.nixlore.dev> <123286.rc633164668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123286#discussion_r633241256
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -80,6 +83,13 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelChecking = false;
> +  preInstallCheck = lib.optionalString stdenv.isDarwin ''
> +    for testexe in $(find ./src/test -maxdepth 1 -type f -executable); do
> +      for lib in $(cd lib && ls *.3.dylib); do
> +        install_name_tool -change $lib $out/lib/$lib $testexe
> +      done
> +    done
> +  '';

Looks to be working! 👍
