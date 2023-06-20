From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 16:06:33 +0000
Message-ID: <238777.rc1235491280@nixpkgs.nixlore.dev>
In-Reply-To: <238777.r1488498390@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.r1488498390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235491280
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +assert drng_hash_drbg -> !drng_chacha20;
> +assert !drng_hash_drbg -> drng_chacha20;
> +assert hash_sha512 -> !hash_sha3_512;
> +assert !hash_sha512 -> hash_sha3_512;
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm";
> +  version = "unstable-2023-06-19";

Please ask upstream for another release. If it isn't responsive, please link the issue here. Afaik, without actual tags, the packages cannot be automatically updated by the [r-ryantm](https://github.com/r-ryantm) bot.
