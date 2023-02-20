From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: init at 20230112
Date: Mon, 20 Feb 2023 02:43:38 +0000
Message-ID: <217181.rc1111405253@nixpkgs.nixlore.dev>
In-Reply-To: <217181.rc1111352191@nixpkgs.nixlore.dev>
References: <217181@nixpkgs.nixlore.dev> <217181.rc1111352191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217181#discussion_r1111405253
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
> @@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
>    meta = with lib; {
>      description = "A GeoLite2 data created by MaxMind";
>      homepage = "https://github.com/Dreamacro/maxmind-geoip";
> -    license = licenses.unfree;
> +    license = licenses.cc-by-sa-40;

IANAL, this is taken from the v2ray-geoip which uses the same data source. In the 4 policies in the EULA:

[Creative Commons Corporation Attribution-ShareAlike 4.0 International License (the "Creative Commons License")](https://creativecommons.org/licenses/by-sa/4.0/)
    [MaxMind Data Processing Addendum ("DPA")](https://www.maxmind.com/data-processing-addendum.pdf)
    [MaxMind Privacy Policy ("PP")](https://www.maxmind.com/en/privacy-policy)
    [MaxMind Website Terms of Use ("WT")](https://www.maxmind.com/en/terms-of-use)

I thought only the CC license applies to the data and the others applies to the website. Alternatively, we can use `unfreeRedistributable` here.
