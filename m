From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rome: init at 12.1.0
Date: Tue, 18 Apr 2023 19:45:36 +0000
Message-ID: <205414.rc1170498295@nixpkgs.nixlore.dev>
In-Reply-To: <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
References: <205414@nixpkgs.nixlore.dev> <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205414#discussion_r1170498295
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rome/default.nix b/pkgs/development/tools/rome/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  cargoSha256 = "sha256-9WTjb8pgk/qyIU8mPT6RF2FZptNylvILHMYvZDyRSMs=";
> +
> +  cargoBuildFlags = [ "--package" "rome_cli"];
> +
> +  preBuild = ''
> +    export RUSTFLAGS="-C strip=symbols"
> +    export ROME_VERSION=${version}

You can set `RUSTFLAGS` & `ROME_VERSION` directly inside the attributes for `buildRustPackage`.
