From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] ffmpeg: apply patches for CVE-2021-3811{4,5} & incorrect segment length
Date: Thu, 19 Aug 2021 21:07:33 +0000
Message-ID: <134788.rc692487828@nixpkgs.nixlore.dev>
In-Reply-To: <134788.patch.568b939c3eb3@nixpkgs.nixlore.dev>
References: <134788@nixpkgs.nixlore.dev> <134788.patch.568b939c3eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134788#discussion_r692487828
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -11,7 +12,28 @@ callPackage ./generic.nix (rec {
> [...]
> +    })
> +    # Fix incorrect segment length in HLS child playlist with fmp4 segment format
> +    # FIXME remove in version 4.5
> +    # https://trac.ffmpeg.org/ticket/9193
> +    # https://trac.ffmpeg.org/ticket/9205
> +    (fetchpatch {
> +      name = "ffmpeg_fix_incorrect_segment_length_in_hls.patch";
> +      url = "https://git.videolan.org/?p=ffmpeg.git;a=commitdiff_plain;h=59032494e81a1a65c0b960aaae7ec4c2cc9db35a";

This commit is also in github: https://github.com/FFmpeg/FFmpeg/commit/59032494e81a1a65c0b960aaae7ec4c2cc9db35a, personally I prefer being able to follow github links to quickly check e.g. if a commit is in the project's `master` yet.
