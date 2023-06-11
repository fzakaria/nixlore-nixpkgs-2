From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Sun, 11 Jun 2023 17:18:12 +0000
Message-ID: <236904.rc1225870365@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1225870365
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

Why not? I thought PHP 8.0 is going EOL and therefore no longer supported by us come November?
