From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: note about systemd unit, add snapshot test
Date: Wed, 30 Mar 2022 01:59:21 +0000
Message-ID: <166291.rc838048403@nixpkgs.nixlore.dev>
In-Reply-To: <166291.patch.77a984fcc8f1@nixpkgs.nixlore.dev>
References: <166291@nixpkgs.nixlore.dev> <166291.patch.77a984fcc8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166291#discussion_r838048403
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
> @@ -38,16 +38,36 @@ in
> [...]
> +        PrivateTmp = "yes";
> +        ProtectControlGroups = "yes";
> +        ProtectHome = "read-only";
> +        ProtectKernelModules = "true";
> +        ProtectKernelTunables = "yes";
> +        ProtectSystem = "strict";
>          Restart = "on-failure";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";

Nit: All these list-looking settings would look nicer as an actual Nix list (e.g. here, as well as `RuntimeDirectory` and `SystemCallFilter`), IMO.
