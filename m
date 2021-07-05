From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix incorrect segment length in hls
Date: Mon, 05 Jul 2021 15:18:14 +0000
Message-ID: <129317.rc664004575@nixpkgs.nixlore.dev>
In-Reply-To: <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
References: <129317@nixpkgs.nixlore.dev> <129317.patch.ae8dd3c149b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129317#discussion_r664004575
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -11,7 +12,17 @@ callPackage ./generic.nix (rec {
> [...]
> +    # https://trac.ffmpeg.org/ticket/9193
> +    # https://trac.ffmpeg.org/ticket/9205
> +    (fetchpatch {
> +      name = "ffmpeg_fix_incorrect_segment_length_in_hls.patch";
> +      url = "http://git.videolan.org/?p=ffmpeg.git;a=commitdiff_plain;h=59032494e81a1a65c0b960aaae7ec4c2cc9db35a";
> +      sha256 = "03zz1lw51kkc3g3vh47xa5hfiz3g3g1rbrll3kcnslvwylmrqmy3";
> +    })
> +  ] ++ lib.optional stdenv.isDarwin [

That'd produce a list with a patch and a list of on patch, you need to use `optionals` or remove the brackets.
