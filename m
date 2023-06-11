From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Sun, 11 Jun 2023 17:24:56 +0000
Message-ID: <236904.rc1225872399@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1225872399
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

PHP 8.0 will be removed completely by then (preparing the PR to do that is in my todo list for next week).

What purpose does it serve to mark it as broken now?
