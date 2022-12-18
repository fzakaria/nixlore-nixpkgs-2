From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 15:04:42 +0000
Message-ID: <206614.rc1051618731@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051542498@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051542498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051618731
X-GitHub-Login: schuelermine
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

`autoPatchelfHook` and `wrapQtAppsHook` have been moved to `nativeBuildInputs`. I tried using `preFixup` and `patchelf` directly but it did not work.
