From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Mon, 12 Jun 2023 15:12:15 +0000
Message-ID: <236904.rc1226829858@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1226829858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -337,6 +337,7 @@ let
>              maintainers = teams.php.members;
>              platforms = platforms.all;
>              outputsToInstall = [ "out" "dev" ];
> +            broken = (versionOlder version "8.1") && (isInOldestRelease 2305); # Will automatically break php < 8.0 with 23.11

> Sooner or later it will become a huge maintenance burden when some dependency is updated that the old version of PHP won't support.

At that point, you'd simply remove that old, deprecated version of PHP. It will have likely been marked as broken/insecure for a while by then, so nobody can complain they weren't warned.

As you correctly stated, we're not a collection of unmaintained or insecure software. No support is guaranteed here. What I'm concerned about however is to keep those deprecated versions around until they actually cause real issues. As long as they do not cause real issues, they do not hurt us.

I wouldn't advocate for keeping it if there were no users but in this case we do have significant users within Nixpkgs. We're even using limesurvey right now for [this year's community survey](https://discourse.nixos.org/t/nix-community-survey-2023/28988).

> just mark it as broken by then during the ZHF process

This is effectively what my PR does. On branch-off, php80 will "automatically" be marked as broken. No 23.11 user can build a system with php80 without explicitly allowing the package.
