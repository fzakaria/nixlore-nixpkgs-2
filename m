From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/factorio: update admin setting
Date: Sun, 21 Mar 2021 23:23:03 +0000
Message-ID: <117044.rc598355236@nixpkgs.nixlore.dev>
In-Reply-To: <117044.rc598146760@nixpkgs.nixlore.dev>
References: <117044@nixpkgs.nixlore.dev> <117044.rc598146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117044#discussion_r598355236
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -35,10 +35,10 @@ let
>      auto_pause = true;
>      only_admins_can_pause_the_game = true;
>      autosave_only_on_server = true;
> -    admins = [];
>      non_blocking_saving = cfg.nonBlockingSaving;
>    } // cfg.extraSettings;
>    serverSettingsFile = pkgs.writeText "server-settings.json" (builtins.toJSON (filterAttrsRecursive (n: v: v != null) serverSettings));
> +  serverAdminsFile = pkgs.writeText "server-admins.json" (builtins.toJSON cfg.admins);

it's kind of irrelevant because it gets passed an argument when invoking the daemon. But I can change it if you prefer the canonical name
