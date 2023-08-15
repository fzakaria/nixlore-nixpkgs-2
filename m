From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix spotify_player build for macos
Date: Tue, 15 Aug 2023 08:24:23 +0000
Message-ID: <249210.rc1294320991@nixpkgs.nixlore.dev>
In-Reply-To: <249210.rc1294311418@nixpkgs.nixlore.dev>
References: <249210@nixpkgs.nixlore.dev> <249210.rc1294311418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249210#discussion_r1294320991
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -26,15 +29,25 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [
>      pkg-config
>      cmake
> +  ] ++ lib.optional stdenv.isDarwin [
> +    rustPlatform.bindgenHook

Seems like it wasn't required for the Linux build, but will add it.
