From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 07:38:25 +0000
Message-ID: <206614.rc1051546512@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051542498@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051542498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051546512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -1,46 +1,39 @@
> [...]
> -    qtbase qtdeclarative qtgraphicaleffects qtquickcontrols2
> -    qtscript qtsvg qttools qtwebengine qtxmlpatterns
> +    libjack2 libpulseaudio libvorbis libogg
> +    lame libsndfile alsa-lib openssl_1_1
> +    qtnetworkauth qtquickcontrols2 qtxmlpatterns qttools
> +    qtx11extras qtdeclarative qtgraphicaleffects qtscript
> +    qtsvg qtwebengine
> +    autoPatchelfHook wrapQtAppsHook

> > Also, why did you switch from `mkDerivation` to `stdenv.mkDerivation` and manually insert `wrapQtAppsHook`?
> 
> FTR this does align with the [currently recommended convention](https://nixos.org/manual/nixpkgs/stable/#qt-default-nix) as of [02924cf](https://github.com/NixOS/nixpkgs/commit/02924cf9514f1bb4cf8d82f80fba64c830afe54d).

The manual doesn't specifically says it's preferred to use `stdenv.mkDerivation` with `wrapQtAppsHook` over `mkDerivation`. I assume that part of the docs was written before the wrapper `mkDerivation` function was created. Otherwise, what would have been the point in defining `mkDerivation`?
