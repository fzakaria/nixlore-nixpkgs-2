From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 15:18:06 +0000
Message-ID: <204198.rc1064159827@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064159827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -212,9 +656,11 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = with maintainers; [ ];
> +    license = with licenses; [ lgpl21Plus ]
> +      ++ optional withGPL gpl2Plus
> +      ++ optional withGPLv3 gpl3Plus
> +      ++ optional withUnfree unfreeRedistributable;
>      platforms = platforms.all;
> -    inherit branch knownVulnerabilities;
> +    maintainers = with maintainers; [ codyopel atemu ];

```suggestion
    maintainers = with maintainers; [ atemu ];
```

Last interaction with this package back in 2015/05. I think it's safe to say they moved on.
