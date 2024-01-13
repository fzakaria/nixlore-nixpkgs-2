From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Sat, 13 Jan 2024 15:20:30 +0000
Message-ID: <243050.rc1451552065@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1441128340@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1441128340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1451552065
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,197 @@
> [...]
> +      }
> +      (lib.mkIf (cfg.dataDir == "/var/lib/libretranslate") {
> +        StateDirectory = "libretranslate";
> +        StateDirectoryMode = "0750";
> +      })
> +      (lib.mkIf (cfg.dataDir != "/var/lib/libretranslate") {
> +        ReadWritePaths = cfg.dataDir;
> +      })];

I think you misunderstood the suggestion a bit. Setting [`serviceConfig.BindPaths`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#BindPaths=) to `[ "${dataDir}:/run/libretranslate" ]` would have the effect of storing all the data in `dataDir`, while the service can find it in `/run/libretranslate`, making it so that we can get rid of the `mkIf`s and `mkMerge`. But it's not that big of a deal.
