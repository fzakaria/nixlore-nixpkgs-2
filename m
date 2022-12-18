From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 16:29:24 +0000
Message-ID: <206614.rc1051629449@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051542498@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051542498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051629449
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

Replying to the comment at my PR (https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1356816813):

> Is `autoPatchelfHook` something bad? Also, I tried with `openssl` and it didn’t work, only `openssl_1_1` worked…

`autoPatchelfHook` is not "bad", it's just that this project shouldn't need it - From what I understand (from the [docs](https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook) and from experience), it should be used only in cases were we declare for a justified reasons that we do not strive to compile the software we package - usually for proprietary software. `musescore` is completely free software, and Google's crashpad, bundled in musescore's source, that needs from some reason to be patched with this hook, is also free software. Hence I don't see a reason to use this hook, and I think we should make the effort to fix the musescore build, such that it will not require this hook.
