From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prune old aliases
Date: Fri, 30 Sep 2022 16:03:00 +0000
Message-ID: <192681.rc984741349@nixpkgs.nixlore.dev>
In-Reply-To: <192681.rc984739240@nixpkgs.nixlore.dev>
References: <192681@nixpkgs.nixlore.dev> <192681.rc984739240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192681#discussion_r984741349
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -815,122 +673,82 @@ mapAliases ({
> [...]
> -  mumble_git = pkgs.mumble; # Added 2019-08-01
> -  murmur_git = pkgs.murmur; # Added 2019-08-01
> +  mumble_git = throw "'mumble_git' has been renamed to/replaced by 'pkgs.mumble'"; # Converted to throw 2022-09-24
> +  murmur_git = throw "'murmur_git' has been renamed to/replaced by 'pkgs.murmur'"; # Converted to throw 2022-09-24
>    mutt-with-sidebar = mutt; # Added 2022-09-17
> -  mysql-client = hiPrio mariadb.client;
> -  mysql = mariadb; # moved from top-level 2021-03-14
> +  mysql-client = throw "'mysql-client' has been renamed to/replaced by 'hiPrio'"; # Converted to throw 2022-09-24

This is a bug in maintainers/scripts/remove-old-aliases.py then. Feel free to submit a PR yourself, I'm currently otherwise occupied.
