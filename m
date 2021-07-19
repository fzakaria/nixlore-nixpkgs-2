From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Mon, 19 Jul 2021 14:41:42 +0000
Message-ID: <118093.rc672361667@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.5f4d5fcfa4e6@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.5f4d5fcfa4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r672361667
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis.nix b/nixos/tests/nextcloud/with-declarative-redis.nix
> @@ -0,0 +1,103 @@
> [...]
> +    nextcloud.succeed(
> +        "${withRcloneEnv} ${copySharedFile}"
> +    )
> +    client.wait_for_unit("multi-user.target")
> +    client.succeed(
> +        "${withRcloneEnv} ${diffSharedFile}"
> +    )
> +  '';

I think it'd make more sense here to actually test if the redis-cache itself is working.
