From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix spotify_player build for macos
Date: Tue, 15 Aug 2023 08:12:52 +0000
Message-ID: <249210.rc1294311418@nixpkgs.nixlore.dev>
In-Reply-To: <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
References: <249210@nixpkgs.nixlore.dev> <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249210#discussion_r1294311418
X-GitHub-Login: dit7ya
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

I think it is alright to include `bindgenHook` for non-darwin too - for future-proofing.
