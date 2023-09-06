From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 12:08:46 +0000
Message-ID: <253610.rc1317182751@nixpkgs.nixlore.dev>
In-Reply-To: <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317182751
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,103 @@
> [...]
> +        serviceConfig = let
> +          configFile = pkgs.writeText "zeronsd.json" (builtins.toJSON {
> +            domain = cfg.domain;
> +            log_level = cfg.logLevel;
> +            token = cfg.apiTokenFile;
> +            wildcard = cfg.wildcardMode;
> +          });
> +          execPreScript = pkgs.writeShellScript "zeronsd-pre" ''

why do this, instead of using systemd's StateDirectory and StateDirectoryMode options?
