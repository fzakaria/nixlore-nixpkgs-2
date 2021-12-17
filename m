From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Fri, 17 Dec 2021 19:50:23 +0000
Message-ID: <149684.rc771657991@nixpkgs.nixlore.dev>
In-Reply-To: <149684.rc767280571@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.rc767280571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r771657991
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

Ok, so how do we suggest we proceed? I can just rebase out the nextcloud change and clean the history up while I'm at it. I'm not overly familiar with nextcloud module and which version of nextcloud is compatble with which mariadb version, so can you maybe do that change?
On the other hand, I'm not sure if we want to default the version of mariadb used on the whole system to something, based on the nextcloud version that's configured. mariadb also doesn't support clean downgrades AFAIR. upgrades also sort-of require manual intervention (running `mysql_upgrade`) rn. not sure if that's documented anywhere.
