From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Mon, 12 Jun 2023 16:33:03 +0000
Message-ID: <236904.rc1226927036@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1226927036
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -337,6 +337,7 @@ let
>              maintainers = teams.php.members;
>              platforms = platforms.all;
>              outputsToInstall = [ "out" "dev" ];
> +            broken = (versionOlder version "8.1") && (isInOldestRelease 2305); # Will automatically break php < 8.0 with 23.11

The fact we were not able to remove PHP 8.0 entirely for 23.05 is already less than ideal: PHP 8.0 security supports ends a bit before the sunset of 23.05.

I'm still not sure to understand what's the point of marking PHP 8.0 as broken right now? It is likely to confuse users as they will end up compiling the package instead of pulling it from the binary cache and there is no easy way to understand why. PHP 8.0 can still be built and installed with no issues which is what `meta.broken` is about.

> I wouldn't advocate for keeping it if there were no users but in this case we do have significant users within Nixpkgs. We're even using limesurvey right now for [this year's community survey](https://discourse.nixos.org/t/nix-community-survey-2023/28988).

PHP 8.1 was released 1.5 year ago, if upstream cannot keep up with PHP releases resources are probably best spent on working to help them with the compat issues instead of trying to keep it in a somewhat working state in `nixpkgs` that will ultimately be insecure.

For Limesurvey since bc48fa8f5e3c09b1c401b21388f2f429df1ad536 the 6.x version was released and it supports PHP 8.1.

https://manual.limesurvey.org/LimeSurvey_roadmap#LimeSurvey_6.0
https://manual.limesurvey.org/index.php?title=Installation_-_LimeSurvey_CE&type=revision&diff=176140&oldid=175637
