From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add txredisapi to matrix-synapse dependencies
Date: Sat, 26 Jun 2021 16:21:49 +0000
Message-ID: <128048.rc659188212@nixpkgs.nixlore.dev>
In-Reply-To: <128048.patch.f7f52a4fbf9c@nixpkgs.nixlore.dev>
References: <128048@nixpkgs.nixlore.dev> <128048.patch.f7f52a4fbf9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128048#discussion_r659188212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/txredisapi.nix b/nixos/tests/txredisapi.nix
> @@ -0,0 +1,27 @@
> [...]
> +    machine =
> +      { pkgs, ... }:
> +
> +      {
> +        services.redis.enable = true;
> +        services.redis.unixSocket = "/run/redis/redis.sock";
> +
> +        environment.systemPackages = with pkgs; [ (python38.withPackages (ps: [ ps.twisted ps.txredisapi ps.mock ]))];

that should probably just be python3
