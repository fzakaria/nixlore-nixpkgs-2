From: "snapdgn" <snapdgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binserve: init at 0.2.0
Date: Wed, 29 Jun 2022 11:34:42 +0000
Message-ID: <179364.rc909520264@nixpkgs.nixlore.dev>
In-Reply-To: <179364.rc909370810@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev> <179364.rc909370810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364#discussion_r909520264
X-GitHub-Login: snapdgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/binserve/default.nix b/pkgs/servers/binserve/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    CoreServices
> +  ];
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock

The package is not present on crates.io, so i guess we can't go along with that.
