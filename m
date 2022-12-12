From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 10:24:23 +0000
Message-ID: <205655.rc1045644770@nixpkgs.nixlore.dev>
In-Reply-To: <205655.rc1045517367@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev> <205655.rc1045517367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#discussion_r1045644770
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -1,8 +1,8 @@
>  { lib, stdenv, makeWrapper, fetchurl, which, pkg-config
>  , libjpeg
>  , ocamlPackages
> -, awscli2, curl, ffmpeg, youtube-dl
> -, runtimePackages ? [ awscli2 curl ffmpeg youtube-dl ]
> +, awscli2, curl, ffmpeg
> +, runtimePackages ? [ awscli2 curl ffmpeg ]

I use it like this here: `pkgs.writers.writeDashBin "youtube-dl" ''${pkgs.yt-dlp}/bin/yt-dlp "$@"''`. but this is not something we should do here IMHO
