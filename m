From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 13:18:20 +0000
Message-ID: <182218.rc928122868@nixpkgs.nixlore.dev>
In-Reply-To: <182218.rc928109390@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.rc928109390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928122868
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1021,6 +1021,7 @@ mapAliases ({
>    pdf2htmlEx = throw "pdf2htmlEx has been removed from nixpkgs, as it was unmaintained"; # Added 2020-11-03
>    pdfmod = throw "pdfmod has been removed"; # Added 2022-01-15
>    pdfread = throw "pdfread has been remove because it is unmaintained for years and the sources are no longer available"; # Added 2021-07-22
> +  pentablet-driver = throw "pentablet-driver has been renamed to xp-pen-g430-driver"; # Added 2022-06-23

> Wait, so should I make this and xp-pen-g430 both throw, or this and xp-pen-g430 both be aliases?

`pentablet-driver` should be an alias, while `xp-pen-g430` should be a throw as it's pretty old now.

> (I personally believe it should be preferred to make it a throw, since it's a simple search-and-replace in the configuration, and there doesn't appear to be any 'warn' option)

Aliases actually throw a warning when a user attempts to rebuild their system with one in the environment, IIRC. Because of that we prefer to have it be an alias for a while so that the users can migrate to the new package name without breaking existing configurations.
