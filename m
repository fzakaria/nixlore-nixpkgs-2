From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 08:36:15 +0000
Message-ID: <205655.rc1045531428@nixpkgs.nixlore.dev>
In-Reply-To: <205655.rc1045517367@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev> <205655.rc1045517367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#discussion_r1045531428
X-GitHub-Login: D4ndellion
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

By default liquidsoaps youtube protocol only looks for the `youtube-dl` binary, but in liquidsoap scripts one can use `settings.protocol.youtube_dl.path.set("yt-dlp")` to switch over.

The list included in the runtime packages are what liquidsoap supports out of the box with no settings set.
