From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sat, 07 Jan 2023 00:00:45 +0000
Message-ID: <204198.rc1063892289@nixpkgs.nixlore.dev>
In-Reply-To: <204198.r1239533863@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.r1239533863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1063892289
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> +assert avformatLibrary -> avcodecLibrary && avutilLibrary; # configure flag since 0.6
> +assert postprocLibrary -> avutilLibrary;
> +assert swresampleLibrary -> soxr != null;
> +assert swscaleLibrary -> avutilLibrary;
> +/*
> + *  External libraries
> + */
> +#assert decklinkExtlib -> blackmagic-design-desktop-video != null

Such comments look like "I forgot to uncomment".
