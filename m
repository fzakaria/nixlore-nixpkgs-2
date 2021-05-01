From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtwebengine: use ffmpeg instead of ffmpeg_3
Date: Sat, 01 May 2021 12:55:32 +0000
Message-ID: <120646.rc624506446@nixpkgs.nixlore.dev>
In-Reply-To: <120646.rc619879077@nixpkgs.nixlore.dev>
References: <120646@nixpkgs.nixlore.dev> <120646.rc619879077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120646#discussion_r624506446
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -159,7 +159,7 @@ qtModule {
>  
>      libevent
>    ] ++ optionals (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) [
> -    ffmpeg_3
> +    ffmpeg

Looking at qmakeFlags above:

```
  qmakeFlags = if stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64
    then [ "--" "-system-ffmpeg" ] ++ optional enableProprietaryCodecs "-proprietary-codecs"
    else optional enableProprietaryCodecs "-- -proprietary-codecs";
```

Maybe we shouldn't? Looks like it was changed in https://github.com/NixOS/nixpkgs/commit/e01c61347e5f5ab030f907a2aaf38d593765b754, but only done for aarch64 to avoid a rebuild.

It's interesting that OfBorg claims this causes 0 rebuilds...
