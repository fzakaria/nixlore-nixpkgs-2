From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Sun, 31 Jan 2021 17:05:54 +0000
Message-ID: <111330.rc567454692@nixpkgs.nixlore.dev>
In-Reply-To: <111330.patch.c37421fee418@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev> <111330.patch.c37421fee418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#discussion_r567454692
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
> @@ -127,6 +127,10 @@ let
>        license = with licenses; if enableUnfree then unfree #ToDo: redistributable or not?
>          else if enableGPL then gpl2Plus else lgpl21Plus;
>        platforms = with platforms; linux ++ darwin;
> +      knownVulnerabilities =
> +        lib.optional (lib.versionOlder version "12.1") "CVE-2017-9051"
> +        ++ lib.optionals (lib.versionOlder version "12.3") [ "CVE-2018-5684" "CVE-2018-5766" ]
> +        ++ lib.optionals (lib.versionOlder version "12.4") [ "CVE-2019-9717" "CVE-2019-9720" ];

The complete list from the links you provided is

CVE-2014-5271
CVE-2015-3395
CVE-2015-5479
CVE-2016-3062
CVE-2016-6832
CVE-2016-7393
CVE-2016-7424
CVE-2016-8675
CVE-2016-8676
CVE-2017-16803
CVE-2017-9051
CVE-2018-11102
CVE-2018-11224
CVE-2018-18826
CVE-2018-18827
CVE-2018-18828
CVE-2018-18829
CVE-2018-19128
CVE-2018-19129
CVE-2018-19130
CVE-2018-20001
CVE-2018-5684
CVE-2018-5766
CVE-2019-14371
CVE-2019-14372
CVE-2019-14441
CVE-2019-14442
CVE-2019-14443
CVE-2019-9717
CVE-2019-9719
CVE-2019-9720

Definitely makes the case that this package should be gone. I guess the thinking then is it isn't really worth the time to lay these all out? I'm okay with that.
