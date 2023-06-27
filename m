From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 10:32:10 +0000
Message-ID: <238777.rc1243519759@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243519759
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +assert drng_hash_drbg != drng_chacha20;
> +assert hash_sha512 != hash_sha3_512;
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm";
> +  version = "0.6.0";
> +
> +  src = fetchzip {

Since the upstream is on GitHub, you should use `fetchFromGitHub`. This will also enable automatic updates via the r-ryantm bot when a new release is tagged on GitHub.
