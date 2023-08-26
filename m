From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sat, 26 Aug 2023 23:08:23 +0000
Message-ID: <227900.rc1306575080@nixpkgs.nixlore.dev>
In-Reply-To: <227900.patch.1430b56362a4@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.patch.1430b56362a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1306575080
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -74,4 +79,7 @@ mkDerivation (args // {
>      maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
>      platforms = platforms.unix;
>    } // (args.meta or {});
> +
> +} // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +  dontWorryAboutQtMismatch = true;

(Now, since I've been made aware of this PR... let's look into it...)

Is this an appropriate change? Mismatches in Qt will lead to severe issues down the line.

I suspect it's a cross-compilation idiosyncrasy here, but without a comment explaining it, I have no way to know for sure.

If a platform name ended-up breaking this check, the platform name should be added to the check.
