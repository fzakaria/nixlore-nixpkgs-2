From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 07:47:21 +0000
Message-ID: <206614.rc1051547553@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051542498@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051542498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051547553
X-GitHub-Login: andersk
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

The commit I linked above, 02924cf9514f1bb4cf8d82f80fba64c830afe54d, is from January 2021, and *removed* a previous recommendation to use `mkDerivation` over `stdenv.mkDerivation`. See also

- #180841
