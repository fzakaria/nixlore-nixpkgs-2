From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 03 Oct 2022 08:31:31 +0000
Message-ID: <189807.rc985512011@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r985512011
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    };
> +
> +    updateScript = ./update.sh;
> +
> +    ui = fetchzip {
> +      name = "uptime-kuma-dist-${finalAttrs.version}";
> +      url = "https://github.com/louislam/uptime-kuma/releases/download/${finalAttrs.version}/dist.tar.gz";
> +      sha256 = "sha256-2fO3OcabCDjGj7Gnniqf3Mw4t90/05P2ofmweHu0oXY=";

is it worth having a uiSha256 on the base definition so it could also benefit from `finalAttrs` or nah?
