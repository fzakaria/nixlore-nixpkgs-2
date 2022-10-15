From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 16:12:27 +0000
Message-ID: <191768.rc996325000@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996034813@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996034813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996325000
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -5,86 +5,30 @@ with lib;
> [...]
> -    SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
> -  } // cfg.extraOptions;
> +  useMysql = cfg.settings.database.type == "mysql";
> +  usePostgresql = cfg.settings.database.type == "postgres";
> +
> +  settingsFormatIni = pkgs.formats.ini {};
> +  configFile = settingsFormatIni.generate "config.ini" cfg.settings;
> +  boolAsString = x: if x then "true" else "false";

This function is unused, and I can't remember why I even needed it in the first place lol.
