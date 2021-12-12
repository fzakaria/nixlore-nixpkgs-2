From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Sun, 12 Dec 2021 14:14:48 +0000
Message-ID: <149684.rc767280571@nixpkgs.nixlore.dev>
In-Reply-To: <149684@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r767280571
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

I'm not sure if we're overcomplicating things here. Yes, it was a mistake from - well - my side to miss the MariaDB incompatibilities with certain Nextcloud versions, but in the end upstream's job to recommend compatible versions and we should follow that as much as possible. So what I'm suggesting is:

* Revert the change here
* Declare a working mariadb package depending on the Nextcloud version (i.e. Nextcloud 23 and later support 10.6[1], older majors use 10.5) and we only check if this combination from services.nextcloud works fine here.

[1] This is just what I think I recall, I haven't checked that, so no guarantee that this example is 100% correct :)
