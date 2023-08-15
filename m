From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix spotify_player build for macos
Date: Tue, 15 Aug 2023 16:55:23 +0000
Message-ID: <249210.rc1294875974@nixpkgs.nixlore.dev>
In-Reply-To: <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
References: <249210@nixpkgs.nixlore.dev> <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249210#discussion_r1294875974
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -26,15 +29,25 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [
>      pkg-config
>      cmake
> +    rustPlatform.bindgenHook
> +  ] ++ lib.optional stdenv.isDarwin [
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
