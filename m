From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Sun, 01 Aug 2021 18:56:27 +0000
Message-ID: <118093.rc680551316@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672361667@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672361667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r680551316
X-GitHub-Login: stuebinm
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

I agree. However, I am unsure how to do that, and since I copied the entire test from `with-postgresql-and-redis.nix` and just changed the redis configuration, I though the test should be sufficient.
