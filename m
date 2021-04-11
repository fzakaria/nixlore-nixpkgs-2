From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: support darwin
Date: Sun, 11 Apr 2021 14:36:23 +0000
Message-ID: <119112.rc611198018@nixpkgs.nixlore.dev>
In-Reply-To: <119112.patch.3ac4604a5232@nixpkgs.nixlore.dev>
References: <119112@nixpkgs.nixlore.dev> <119112.patch.3ac4604a5232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119112#discussion_r611198018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
> @@ -30,13 +35,15 @@ stdenv.mkDerivation rec {
>    # They use 'install -s', that calls the native strip instead of the cross
>    postConfigure = ''
>      sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    sed -i -e 's,x86_64-apple-darwin-ranlib,${cctools}/bin/ranlib,g' config.mk

Cna we use substituteInPlace here?
