From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Tue, 29 Nov 2022 09:43:09 +0000
Message-ID: <202629.rc1034516168@nixpkgs.nixlore.dev>
In-Reply-To: <202629.rc1034404074@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev> <202629.rc1034404074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#discussion_r1034516168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -370,25 +370,23 @@ buildStdenv.mkDerivation ({
> [...]
> -  ++ lib.optional (lib.versionAtLeast version "100") (flag sndioSupport "sndio")
> -  ++ flag ffmpegSupport "ffmpeg"
> -  ++ flag jemallocSupport "jemalloc"
> -  ++ flag geolocationSupport "necko-wifi"
> -  ++ flag gssSupport "negotiateauth"
> -  ++ flag webrtcSupport "webrtc"
> -  ++ flag crashreporterSupport "crashreporter"
> -  ++ lib.optional (!drmSupport) "--disable-eme"

Seems to be the only missing line.
