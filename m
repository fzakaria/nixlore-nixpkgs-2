From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: use system jemalloc
Date: Sat, 15 Jul 2023 05:55:32 +0000
Message-ID: <243398.rc1264337518@nixpkgs.nixlore.dev>
In-Reply-To: <243398.patch.befee916551b@nixpkgs.nixlore.dev>
References: <243398@nixpkgs.nixlore.dev> <243398.patch.befee916551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243398#discussion_r1264337518
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -20,19 +20,21 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/redis/redis/commit/bfe50a30edff6837897964ac3374c082b0d9e5da.patch";
>        sha256 = "sha256-0GMiygbO7LbL1rnuOByOJYE2BKUSI+yy6YH781E2zBw=";
>      })
> +    # use system jemalloc
> +    (fetchpatch {

nitpick, I think we can use `fetchurl`. See: https://github.com/NixOS/nixpkgs/issues/240141
