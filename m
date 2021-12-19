From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Sun, 19 Dec 2021 14:56:42 +0000
Message-ID: <149684.rc771960952@nixpkgs.nixlore.dev>
In-Reply-To: <149684.rc767280571@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.rc767280571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r771960952
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -1,21 +1,27 @@
> [...]
> -      nextcloudVersion = ver;
> +      inherit (ver) nextcloudVersion mariadbVersion;
>      };
> -  })
> -{ }
> -  [ 21 22 23 ]
> +  }) { }
> +(lib.cartesianProductOfSets { nextcloudVersion = nextcloudVersions; mariadbVersion = mariadbVersions; })

How about setting it with `mkDefault` and perhaps even throw an eval warning if the default is used? (i.e. `mkDefault (lib.warn "using mariadb x.y for nextcloud" pkgs.mariadb_x_y)`?
