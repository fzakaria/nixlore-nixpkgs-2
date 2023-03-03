From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 03 Mar 2023 11:05:10 +0000
Message-ID: <217424.rc1124312831@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117655993@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117655993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1124312831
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

@minijackson oh in my mind those optional gtk dependencies were in nativeBuildInputs for some reason... i'm very sorry. I'm going to revert the removal. @SuperSandro2000 I'm not going to remove the optional gtk dependencies per Carla's maintainer and @minijackson insights.
