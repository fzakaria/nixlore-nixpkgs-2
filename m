From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix spotify_player build for macos
Date: Tue, 15 Aug 2023 16:55:06 +0000
Message-ID: <249210.rc1294875738@nixpkgs.nixlore.dev>
In-Reply-To: <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
References: <249210@nixpkgs.nixlore.dev> <249210.patch.34f8d5399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249210#discussion_r1294875738
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -8,6 +8,9 @@
>  , dbus
>  , fontconfig
>  , libsixel
> +, stdenv
> +, darwin
> +, makeWrapper

Can you please use `makeBinaryWrapper`, especially if you're looking to get it working on Darwin archs.
```suggestion
, makeBinaryWrapper
```
