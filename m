From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Tue, 13 Dec 2022 14:13:36 +0000
Message-ID: <204198.rc1047206200@nixpkgs.nixlore.dev>
In-Reply-To: <204198.patch.7a85f4dac81d@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.patch.7a85f4dac81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1047206200
X-GitHub-Login: AndersonTorres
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

Following that discussion about splicing and avoiding `inherit ()` in all-packages, it would be more useful to control this with a `...Support` flag.
