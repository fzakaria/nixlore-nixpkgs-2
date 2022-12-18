From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 07:01:49 +0000
Message-ID: <206614.rc1051542498@nixpkgs.nixlore.dev>
In-Reply-To: <206614.patch.ba1e9e6b6249@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.patch.ba1e9e6b6249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051542498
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

`autoPatchelfHook` and `wrapQtAppsHook` should be in `nativeBuildInputs`. Also, why did you switch from `mkDerivation` to `stdenv.mkDerivation` and manually insert `wrapQtAppsHook`?

Regarding patching binaries, upstream should be completely open source, hence I think we should track down what binaries are not compiled and why, and fix that (send patches upstream if needed).
