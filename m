From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Mon, 24 Oct 2022 00:15:41 +0000
Message-ID: <197304.rc1002800197@nixpkgs.nixlore.dev>
In-Reply-To: <197304.rc1002781907@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev> <197304.rc1002781907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#discussion_r1002800197
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15739,12 +15739,8 @@ with pkgs;
> [...]
> -    # Break the cycle by disabling pipewire support in our ffmpeg.
> -    ffmpeg = ffmpeg.override {
> -      SDL2 = SDL2.override {
> -        pipewireSupport = false;
> -      };
> -    };
> +    # Break the cycle by depending on ffmpeg-headless.
> +    ffmpeg = ffmpeg-headless;

It's only used in https://github.com/PipeWire/pipewire/blob/master/spa/plugins/ffmpeg/ffmpeg.c and friends, and just for encoding/decoding, so only `libavcodec`. The `-headless` changes shouldn't affect this (except _maybe_ the change to `libva-minimal`, but I seriously doubt that would hurt).
