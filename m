From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cargo-c and a C-API for rav1e
Date: Thu, 18 Jun 2020 16:57:33 +0000
Message-ID: <91050.rc442371134@nixpkgs.nixlore.dev>
In-Reply-To: <91050.patch.2608e5266418@nixpkgs.nixlore.dev>
References: <91050@nixpkgs.nixlore.dev> <91050.patch.2608e5266418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91050#discussion_r442371134
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -R ./* $out/
> +      cp ${cargoLock} $out/Cargo.lock
> +    '';
> +  };

Maybe we should add an abstraction for this? Ideally `buildRustPackage` should support adding the `Cargo.lock` file before fetching the crates.
