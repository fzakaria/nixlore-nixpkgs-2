From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Wed, 01 Mar 2023 22:42:06 +0000
Message-ID: <217424.rc1122376526@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117655993@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117655993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1122376526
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

(my previous deleted comments didn't make sense)

the change here removes the optional gtk2 and gtk3 from nativeBuildInputs, which I think is ok since Carla maintainer said there is no need for in build time. nativeBuildInputs are not a dependency run time afaik. So removing from nativeBuildInputs would not break more than what already is broken.  So what we would need is move the optional gtk dependencies to buildInputs instead.
