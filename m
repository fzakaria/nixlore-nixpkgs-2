From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 12:18:21 +0000
Message-ID: <162624.rc825293405@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825293405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +      }
> +
> +      # Redis database settings. Redis is used for caching and for queuing background tasks such as webhook events. A separate
> +      # configuration exists for each. Full connection details are required in both sections, and it is strongly recommended
> +      # to use two separate database IDs.
> +      REDIS = {
> +          'tasks': {
> +              'URL': 'unix://${config.services.redis.servers.netbox.unixSocket}?db=0',

This is pinned to a local redis instance only, which I think is fine for now, especially since it has the benefit that we can use unix sockets to connect.
