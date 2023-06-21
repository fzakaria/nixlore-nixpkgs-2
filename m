From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:16:17 +0000
Message-ID: <238777.rc1237264477@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235668790@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235668790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237264477
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, es_hwrand ? true
> +, hash_sha512 ? false
> +, hash_sha3_512 ? true
> +, debugMode ? false
> +}:
> +
> +assert drng_hash_drbg -> !drng_chacha20;
> +assert !drng_hash_drbg -> drng_chacha20;

That is right. The 4 lines are now changed to 2 lines that are functionally the same. See commit: 1f5bc3d821bf1d1d80b654a2eb29080335f7d6be.
