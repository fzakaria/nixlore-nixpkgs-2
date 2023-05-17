From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 19:19:59 +0000
Message-ID: <226088.rc1196962122@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1186723670@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1186723670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196962122
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -530,6 +520,10 @@ in {
>        This option was removed because Syncthing now has the inotify functionality included under the name "fswatcher".
>        It can be enabled on a per-folder basis through the web interface.
>      '')
> +    (mkRenamedOptionModule [ "services" "syncthing" "extraOptions" ] [ "services" "syncthing" "settings" ])
> +    (mkRenamedOptionModule [ "services" "syncthing" "folders" ] [ "services" "syncthing" "settings" "folders" ])

I've added an assertion in https://github.com/NixOS/nixpkgs/pull/232439. We can't use the module system for this because of https://github.com/NixOS/nixpkgs/issues/96006.

Could you open a PR for the release note entry?
