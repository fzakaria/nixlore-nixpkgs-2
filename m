From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 20:34:58 +0000
Message-ID: <120479.rc879845109@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc879534237@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc879534237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r879845109
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    skia-pathops
> +    srt
> +    tqdm
> +    watchdog
> +
> +    cairo
> +    ffmpeg
> +    xdg-utils

yeah... i've looked into this again and it turned out that we don't need `xdg-utils` at all (i think it was a relict from the existing manim package i started from),  but we do need `ffmpeg`because otherwise manim  cannot produce any video files at runtime => ffmpeg has to be in propagatedBuildInputs. `cairo` is fine in buildInputs.
