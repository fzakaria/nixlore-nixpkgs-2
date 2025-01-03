From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 07:16:07 +0000
Message-ID: <242084.rc1901522658@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900919966@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900919966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901522658
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +489,37 @@ in
> [...]
> +    };
> +
> +    systemd.services.paperless-exporter = {
> +      description = "paperless exporter service";
> +      serviceConfig.User = cfg.user;
> +      script = ''
> +        set -e
> +        cd ${cfg.dataDir}

Sure. However, this makes it easier to manually run the script for debugging purposes.
