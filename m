From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 13 Jan 2023 21:12:20 +0000
Message-ID: <204198.rc1070061136@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1047206200@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1047206200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1070061136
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

I decided to just use ours.
