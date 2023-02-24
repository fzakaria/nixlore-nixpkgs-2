From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 24 Feb 2023 23:41:57 +0000
Message-ID: <217424.rc1117808828@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117655993@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117655993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117808828
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/common.nix b/pkgs/applications/audio/carla/common.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pythonPath = with python3Packages; [
> +    rdflib pyliblo
> +  ] ++ lib.optional withFrontend pyqt5;
> +
> +  buildInputs = [
> +    file liblo alsa-lib fluidsynth jack2 libpulseaudio libsndfile
> +  ] ++ lib.optional withQt qtbase
> +    ++ lib.optional withGtk2 gtk2

seems carla needs it for some stuff at runtime https://github.com/falkTX/Carla/discussions/1747#discussioncomment-5105331

what do you think?
