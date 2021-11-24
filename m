From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 00:40:37 +0000
Message-ID: <126411.rc755611380@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.1bf996c3b362@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.1bf996c3b362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r755611380
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -113,6 +113,7 @@ qtModule {
>    ] ++ lib.optionals stdenv.isDarwin [
>      "-DMAC_OS_X_VERSION_MAX_ALLOWED=MAC_OS_X_VERSION_10_12"
>      "-DMAC_OS_X_VERSION_MIN_REQUIRED=MAC_OS_X_VERSION_10_12"
> +    "-Wno-elaborated-enum-base"

Should this be `stdenv.isClang`?
