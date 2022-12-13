From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Tue, 13 Dec 2022 14:49:16 +0000
Message-ID: <204198.rc1047257665@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1047206200@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1047206200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1047257665
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18975,30 +18975,27 @@ with pkgs;
> [...]
> +    ffmpegVariant = "headless";
>    };
>  
>    ffmpeg_4 = callPackage ../development/libraries/ffmpeg/4.nix {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa CoreMedia VideoToolbox;
> -  };
> +    # TODO still necessary?
> +    # rtmpdump = null; # Prefer the built-in RTMP implementation

Yes absolutely, I'm just wondering whether we should still favour the built-in rtmp implementation.
