From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Tue, 04 Jan 2022 17:25:02 +0000
Message-ID: <149684.rc778258931@nixpkgs.nixlore.dev>
In-Reply-To: <149684.rc767280571@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.rc767280571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r778258931
X-GitHub-Login: ajs124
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

Hm. What would we `mkDefault` to though? 10.5 for all relases < 23? I'm not sure I can commit to maintaining that mapping, tbh. I've rebased the nextcloud changes out, for now.
