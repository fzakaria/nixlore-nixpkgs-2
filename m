From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Sun, 11 Jun 2023 20:14:09 +0000
Message-ID: <236904.rc1225916975@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1225916975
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

I wouldn't flat out remove in but rather mark it as broken/insecure. That way you can still opt into using dependant packages on your own risk.

The maintenance burden for a (marked broken) php80 should be close to nil.
