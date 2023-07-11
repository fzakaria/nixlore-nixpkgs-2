From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 20:32:49 +0000
Message-ID: <242026.rc1260250786@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1259475059@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1259475059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260250786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse-workers.nix b/nixos/tests/matrix/synapse-workers.nix
> @@ -0,0 +1,45 @@
> [...]
> +            CREATE DATABASE "matrix-synapse" WITH OWNER "matrix-synapse"
> +            TEMPLATE template0
> +            LC_COLLATE = "C"
> +            LC_CTYPE = "C";
> +          '';
> +        };
> +
> +        services.redis.servers."".enable = true;

I was not quite correct, it is the renamed option from the old ones, we should name the redis instance. https://github.com/NixOS/nixpkgs/blob/67ecd3fd9d46c3e4a29e0e5712ec1f618b140b02/nixos/modules/services/databases/redis.nix#L29-L49

```suggestion
        services.redis.servers."matrix-synapse".enable = true;
```
