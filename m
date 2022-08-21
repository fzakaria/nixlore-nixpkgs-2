From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Sun, 21 Aug 2022 18:54:03 +0000
Message-ID: <185507.rc950886365@nixpkgs.nixlore.dev>
In-Reply-To: <185507.patch.9695c4ee8d1d@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.patch.9695c4ee8d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r950886365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -109,98 +114,118 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir $out/lib
> -    cp generated/${osname}/release/${bits}/libphobos2.* $out/lib
> +    runHook preInstall
> +
> +    install -Dm755 ${pathToDmd} $out/bin/dmd
> +
> +    mkdir -p $out/share/man
> +    cp -r dmd/docs/man/man* $out/share/man/

Use installManPage
