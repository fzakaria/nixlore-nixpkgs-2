From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Sun, 23 Oct 2022 22:25:03 +0000
Message-ID: <197304.rc1002781907@nixpkgs.nixlore.dev>
In-Reply-To: <197304.patch.05a5700ae285@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev> <197304.patch.05a5700ae285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#discussion_r1002781907
X-GitHub-Login: Atemu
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

What does pipewire use ffmpeg for? Just want to make sure we're not giving it an ffmpeg that's missing critical functionality.
