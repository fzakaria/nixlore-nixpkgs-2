From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Fri, 26 Feb 2021 17:54:46 +0000
Message-ID: <106063.rc583816160@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r583816160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # LevelDB can't be unvendored and it requires cmake to be built
> +  nativeBuildInputs = [ pkg-config cmake protobuf git ];
> +  buildInputs = [ openssl zlib bzip2 leveldb ];
> +  checkInputs = [ nodePackages.ganache-cli curl gnumake ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  OPENSSL_NO_VENDOR = 1;

I would be happier if all the ENVs would be exported in preConfigure or where needed.
