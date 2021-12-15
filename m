From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-frameworks: 5.87 -> 5.89
Date: Wed, 15 Dec 2021 04:42:39 +0000
Message-ID: <150669.rc769236571@nixpkgs.nixlore.dev>
In-Reply-To: <150669.patch.e8d85c6c8c99@nixpkgs.nixlore.dev>
References: <150669@nixpkgs.nixlore.dev> <150669.patch.e8d85c6c8c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150669#discussion_r769236571
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kinit/default.nix b/pkgs/development/libraries/kde-frameworks/kinit/default.nix
> @@ -14,7 +14,6 @@ mkDerivation {
>      kconfig kcrash ki18n kio kservice kwindowsystem
>    ];
>    patches = [
> -    ./0001-kinit-libpath.patch

Is it okay to drop the patch?

I'd want the patch's author (@ttuegel) to review. Things relied on `NIX_PROFILES` for a while, not sure if it still does, or can. And not sure how this can or would break with `nix-env` installed or `nix-shell` ran KDE apps.

~~By the way, I believe the relevant equivalent code lives now in [`static QString findSharedLib(const QString &lib)`](https://invent.kde.org/frameworks/kinit/-/blob/v5.89.0/src/kdeinit/kinit.cpp#L1398).~~

Uh, ignore that specific hint, it's removed in patch `0003`. Though I'm unsure if the behaviour wasn't moved elsewhere, I still need to check.
