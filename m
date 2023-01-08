From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 14:18:50 +0000
Message-ID: <204198.rc1064150836@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1063891806@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1063891806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064150836
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> -    url = "https://www.ffmpeg.org/releases/${pname}-${version}.tar.bz2";
> -    inherit sha256;
> -  };
> +/*
> + *  Licensing dependencies
> + */
> +assert version3Licensing -> gplLicensing;
> +assert nonfreeLicensing -> gplLicensing && version3Licensing;

These were carried over from ffmpeg-full. I threw out a bunch of asserts already.

This one likely represents assertions inside the configure scripts. I'll take a look.
