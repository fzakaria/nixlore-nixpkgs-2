From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cinemagoer: init 2022.2.11
Date: Tue, 09 Aug 2022 16:06:59 +0000
Message-ID: <185709.rc941534208@nixpkgs.nixlore.dev>
In-Reply-To: <185709.rc941484209@nixpkgs.nixlore.dev>
References: <185709@nixpkgs.nixlore.dev> <185709.rc941484209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185709#discussion_r941534208
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -90,6 +90,7 @@ mapAliases ({
>    hdlparse = throw "hdlparse has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
>    hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty"; # added 2022-04-29
>    IMAPClient = imapclient; # added 2021-10-28
> +  imdbpy = throw "imdbpy has been renamed to cinemagoer"; # added 2022-08-08

> Why not
> ?

Probably it's a good idea to keep the throw: If you consider that [there are 17 packages still depending on the deprecated name](https://libraries.io/pypi/IMDbPY/dependents) and that https://pypi.org/project/imdbpy is not capable of doing the redirect alone, this throw here may help people to consider pushing the updates upstream. Who knows how many end-users scripts are also using the outdated package...

TL;DR: Good for increasing awareness of the change.
