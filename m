From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtwebengine: use ffmpeg instead of ffmpeg_3
Date: Sat, 01 May 2021 13:10:24 +0000
Message-ID: <120646.rc624508215@nixpkgs.nixlore.dev>
In-Reply-To: <120646.rc619879077@nixpkgs.nixlore.dev>
References: <120646@nixpkgs.nixlore.dev> <120646.rc619879077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120646#discussion_r624508215
X-GitHub-Login: dotlambda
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

> Maybe we shouldn't? Looks like it was changed in [e01c613](https://github.com/NixOS/nixpkgs/commit/e01c61347e5f5ab030f907a2aaf38d593765b754), but only done for aarch64 to avoid a rebuild.

Yes, let's use system ffmpeg on all platforms.

> It's interesting that OfBorg claims this causes 0 rebuilds...

That's because ofborg only checks on x86_64.
