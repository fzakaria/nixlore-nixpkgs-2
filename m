From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 13:08:37 +0000
Message-ID: <238777.rc1243707227@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1243519759@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1243519759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243707227
X-GitHub-Login: ORichterSec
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

I have changed it now back, so that it uses fetchFromGitHub.
Also `rev` now is changed to `rev="v${version}"`
