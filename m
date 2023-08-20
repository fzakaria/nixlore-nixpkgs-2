From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 15:02:28 +0000
Message-ID: <250356.rc1299392138@nixpkgs.nixlore.dev>
In-Reply-To: <250356.rc1299391962@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.rc1299391962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1299392138
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,80 @@
> [...]
> +        CacheDirectory = "timetagger";
> +        RuntimeDirectoryPreserve = true;
> +
> +        Environment = {
> +          TIMETAGGER_BIND = "${cfg.address}:${cfg.port}";
> +        };
> +
> +        ExecStart = "${cfg.packages}/bin/.timetagger-wrapper start";

Because the package sets the environment variable which address/port to bind to.
