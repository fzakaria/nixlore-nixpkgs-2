From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 07:15:21 +0000
Message-ID: <242084.rc1901522328@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900924381@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900924381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901522328
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +489,37 @@ in
> [...]
> +      serviceConfig.User = cfg.user;
> +      script = ''
> +        set -e
> +        cd ${cfg.dataDir}
> +        echo "Running pre script ..."
> +        ${cfg.exporter.postScript}
> +
> +        echo "Exporting documents ..."

Yeah, I get that. However, I'm more a fan on the side of providing some output to be able to diagnose issues (like things getting silently stuck) and helping my future me debug things without being lost in a black hole.
