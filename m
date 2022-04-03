From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: enable tests
Date: Sun, 03 Apr 2022 17:24:11 +0000
Message-ID: <164059.rc841253061@nixpkgs.nixlore.dev>
In-Reply-To: <164059.rc841246772@nixpkgs.nixlore.dev>
References: <164059@nixpkgs.nixlore.dev> <164059.rc841246772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164059#discussion_r841253061
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -44,7 +45,26 @@ stdenv.mkDerivation rec {
> [...]
> +    # disable test "Connect multiple replicas at the same time": even
> +    # upstream find this test too timing-sensitive
> +    substituteInPlace tests/integration/replication.tcl \
> +      --replace 'foreach mdl {no yes}' 'foreach mdl {}'
> +
> +    ./runtest \
> +      --no-latency \
> +      --timeout 2000 \

Two thousand I'm afraid
