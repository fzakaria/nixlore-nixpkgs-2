From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix incorrect segment length in hls
Date: Mon, 05 Jul 2021 16:01:48 +0000
Message-ID: <129317.rc664028953@nixpkgs.nixlore.dev>
In-Reply-To: <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
References: <129317@nixpkgs.nixlore.dev> <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129317#discussion_r664028953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -11,7 +12,18 @@ callPackage ./generic.nix (rec {
> [...]
> +  patches = [
> +    # Fix incorrect segment length in HLS child playlist with fmp4 segment format
> +    # This patch included to next version
> +    # https://trac.ffmpeg.org/ticket/9193
> +    # https://trac.ffmpeg.org/ticket/9205
> +    (fetchpatch {
> +      name = "ffmpeg_fix_incorrect_segment_length_in_hls.patch";
> +      url = "http://git.videolan.org/?p=ffmpeg.git;a=commitdiff_plain;h=59032494e81a1a65c0b960aaae7ec4c2cc9db35a";

```suggestion
      url = "https://git.videolan.org/?p=ffmpeg.git;a=commitdiff_plain;h=59032494e81a1a65c0b960aaae7ec4c2cc9db35a";
```
