From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: don't require AVX2 instructions
Date: Mon, 31 Jul 2023 06:51:20 +0000
Message-ID: <245884.rc1278857613@nixpkgs.nixlore.dev>
In-Reply-To: <245884.rc1278631150@nixpkgs.nixlore.dev>
References: <245884@nixpkgs.nixlore.dev> <245884.rc1278631150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245884#discussion_r1278857613
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -17,6 +17,7 @@
>  , gtest
>  , doxygen
>  , fixDarwinDylibNames
> +, useAVX2 ? false

@risicle Is this `hostplatform.avx2Support` setting then also disabled for all builders that produce the packages for nixkpgs? Otherwise it defeats the purpose of getting reproducible packages in the cache.
