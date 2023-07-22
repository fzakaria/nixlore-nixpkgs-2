From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Sat, 22 Jul 2023 10:36:08 +0000
Message-ID: <244723.rc1271279867@nixpkgs.nixlore.dev>
In-Reply-To: <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1271279867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -29,14 +36,17 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    makeWrapper
>    ];
>  
>    buildInputs = [
> +    gdk-pixbuf

It will need to also go to `nativeBuildInputs` for the build time programs.
