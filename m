From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 23:21:30 +0000
Message-ID: <253610.rc1317922034@nixpkgs.nixlore.dev>
In-Reply-To: <253610.rc1317182751@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.rc1317182751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317922034
X-GitHub-Login: dstengele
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

Zeronsd needs to talk to the zerotier-one daemon in order to get information about the available networks and their interfaces. Requests to the daemon are authenticated by a token that is saved in that restricted file by the zerotier-one unit.

I didn't want to run this as root as described in the documentation, so this workaround was required.
