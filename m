From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Sat, 13 Mar 2021 21:33:54 +0000
Message-ID: <106492.rc593804099@nixpkgs.nixlore.dev>
In-Reply-To: <106492.patch.eb94a3205672@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.patch.eb94a3205672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r593804099
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,186 @@
> [...]
> +      "${name}" = {
> +        inherit uid;
> +        group = cfg.group;
> +        description = "Peertube user";
> +        home = cfg.runtimeDir;
> +        useDefaultShell = true;
> +        # todo: fix this. needed for postgres authentication
> +        password = "peertube";

This would need to be fixed I think. Does peertube not support unix socket authentication for postgresql as I think this is the approach other services take?
