From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Thu, 02 Mar 2023 03:11:24 +0000
Message-ID: <218614.rc1122555150@nixpkgs.nixlore.dev>
In-Reply-To: <218614@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#discussion_r1122555150
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -50,6 +50,7 @@ mapAliases ({
>    bt_proximity = bt-proximity; # added 2021-07-02
>    BTrees = btrees; # added 2023-02-19
>    carrot = throw "carrot has been removed, as its development was discontinued in 2012"; # added 2022-01-18
> +  cchardet = faust-cchardet; # added 2023-02-14

On second thought, won't that bite us with regards to packages relying on aliases?

```
❯ rg cchardet -l
pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
pkgs/development/python-modules/cchardet/default.nix
pkgs/development/python-modules/aiohttp/default.nix
pkgs/development/python-modules/surepy/default.nix
pkgs/development/python-modules/nextcord/default.nix
pkgs/development/python-modules/vulcan-api/default.nix
pkgs/development/python-modules/clevercsv/default.nix
pkgs/applications/misc/calibre/default.nix
pkgs/servers/home-assistant/appdaemon.nix
pkgs/tools/backup/grab-site/default.nix
pkgs/tools/security/xcat/default.nix
pkgs/tools/security/cve-bin-tool/default.nix
```
