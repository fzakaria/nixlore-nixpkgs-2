From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: patch to fix xkb layout crash
Date: Wed, 19 Apr 2023 16:13:56 +0000
Message-ID: <227077.rc1171570542@nixpkgs.nixlore.dev>
In-Reply-To: <227077.patch.df8e7b62b251@nixpkgs.nixlore.dev>
References: <227077@nixpkgs.nixlore.dev> <227077.patch.df8e7b62b251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227077#discussion_r1171570542
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -131,6 +131,8 @@ qtModule {
>    patches = [
>      ../patches/qtwebengine-darwin-no-low-latency-flag.patch
>      ../patches/qtwebengine-darwin-no-copy-certificate-chain.patch
> +    # Don't assume /usr/share/x11, see https://github.com/NixOS/nixpkgs/issues/226484
> +    ../patches/qtwebengine-xkb-includes.patch
>    ];

Maybe get rid of lines 164-166, since this is now a noop? (I can't put the comment there)
