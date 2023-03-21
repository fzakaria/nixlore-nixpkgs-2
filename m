From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/modules/qtbase.nix: add configureFlags for cross
Date: Tue, 21 Mar 2023 03:12:20 +0000
Message-ID: <220313.rc1142852741@nixpkgs.nixlore.dev>
In-Reply-To: <220313.rc1132892315@nixpkgs.nixlore.dev>
References: <220313@nixpkgs.nixlore.dev> <220313.rc1132892315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220313#discussion_r1142852741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -227,7 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-L" "${icu.out}/lib"
>      "-I" "${icu.dev}/include"
>      "-pch"
> -  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
>      "-device ${qtPlatform stdenv.hostPlatform}"
>      "-device-option CROSS_COMPILE=${stdenv.cc.targetPrefix}"
>    ]

6d76aa30011ff92450ba5ab7397cdf98fdbc03cd
