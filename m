From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nflz: init at 1.0.2
Date: Sat, 18 Feb 2023 12:55:35 +0000
Message-ID: <216867.rc1111014357@nixpkgs.nixlore.dev>
In-Reply-To: <216867.rc1110531567@nixpkgs.nixlore.dev>
References: <216867@nixpkgs.nixlore.dev> <216867.rc1110531567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216867#discussion_r1111014357
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nflz/default.nix b/pkgs/misc/nflz/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nflz";
> +  version = "1.0.2";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-c9+79zrIU/M1Rh+DiaLJzbrNSa4IKrYk1gP0dsabUiw=";

Both compile, so both are right in this sense. Under the code they are mostly interchangeable, or more precisely there is a legacy compatibility layer.

My intention here in this specific request is to be future-proof.

Not a long time ago we employed MD5 hashes, but nowadays we use SHA256 (and there is some support for SHA512).

When in the future a new super duper hash algorithm arrives, it will be better to write, say,

`hash = "sha1024-xxxxxxxx";`

instead of

`sha1024 = "sha1024-xxxxxxxx";`

(Indeed, NetBSD is already using a new hash algo, Blake2. This is not a too distant future, after all...)
