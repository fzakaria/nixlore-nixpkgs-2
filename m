From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Sat, 12 Aug 2023 07:20:52 +0000
Message-ID: <246447.rc1292127503@nixpkgs.nixlore.dev>
In-Reply-To: <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1292127503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -7,17 +7,31 @@ let
> [...]
>          let
>            jqFilter = "."
> -            + lib.optionalString (cfg.database.host != null) "[0].db.password = \"'\"'\"$(cat ${lib.escapeShellArg cfg.database.passwordFile})\"'\"'\""
> +            + " | .[0].hmac_key = \"'\"'\"$(cat ${lib.escapeShellArg finalHmacKeyFile})\"'\"'\""
> +            + lib.optionalString (cfg.database.host != null) " | .[0].db.password = \"'\"'\"$(cat ${lib.escapeShellArg cfg.database.passwordFile})\"'\"'\""
>              + " | .[0]"
>              + lib.optionalString (cfg.extraSettingsFile != null) " * .[1]";
>            jqFiles = [ settingsFile ] ++ lib.optional (cfg.extraSettingsFile != null) cfg.extraSettingsFile;

This is a real mess, if you have the time I'd really appreciate a refactoring of this. Ideally avoiding any escaping madness by having a constant `jq` expression and using `jq`'s `--arg` combined with `lib.escapeShellArg` to pass in values.
