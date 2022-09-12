From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Mon, 12 Sep 2022 14:06:36 +0000
Message-ID: <188949.rc968466488@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r968466488
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,227 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.listmonk;
> +  tomlFormat = pkgs.formats.toml { };
> +  cfgFile = tomlFormat.generate "listmonk.toml" cfg.settings;
> +  setDatabaseOption = key: value:
> +    "UPDATE settings SET value = '${
> +      builtins.toJSON value

will break if `value` contains `'`
