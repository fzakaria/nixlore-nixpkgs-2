From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Fri, 30 Apr 2021 06:37:51 +0000
Message-ID: <119719.rc623644350@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc623494575@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc623494575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623644350
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,273 @@
> [...]
> +        SECRET_KEY = f.readline().rstrip()
> +
> +    ${cfg.seahubExtraConf}
> +  '';
> +
> +  seafRoot = "/var/lib/seafile"; # hardcode it due to dynamicuser
> +  ccnetDir = "${seafRoot}/ccnet";
> +  dataDir = "${seafRoot}/data";

I prefer to have everything under `/var/lib/seafile`: this is easier to backup and data directory alone would be useless without the associated databases. (never tried this, but this is from [reading the backup documentation](https://manual.seafile.com/maintain/backup_recovery/)).
