From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krill: init at 0.9.4
Date: Wed, 29 Dec 2021 16:08:12 +0000
Message-ID: <152487.rc776396776@nixpkgs.nixlore.dev>
In-Reply-To: <152487.rc776386730@nixpkgs.nixlore.dev>
References: <152487@nixpkgs.nixlore.dev> <152487.rc776386730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152487#discussion_r776396776
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256:0ksh68giq3yd8k7vynxdl13ccysl6i5ag2nz9nknbnrvpv201c88";
> +
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildNoDefaultFeatures = true;

I don't think that applies to this package necessarily as well. He passes the sock feature one line further down, looking at the Cargo.toml of routinator we can see that he's avoiding building the `UI` feature.
