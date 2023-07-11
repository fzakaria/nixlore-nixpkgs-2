From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 20:44:22 +0000
Message-ID: <242026.rc1260261073@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1259475059@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1259475059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260261073
X-GitHub-Login: D4ndellion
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

I agree, it's just that this requires more setup on the synapse side since it was hardcoded to talk to redis over tcp on `localhost:6379` which is exactly what the `""` named redis server is. But yes I will change this when implementing the socket options
