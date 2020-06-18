From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cargo-c and a C-API for rav1e
Date: Thu, 18 Jun 2020 16:55:46 +0000
Message-ID: <91050.rc442370072@nixpkgs.nixlore.dev>
In-Reply-To: <91050.patch.7024a01211d9@nixpkgs.nixlore.dev>
References: <91050@nixpkgs.nixlore.dev> <91050.patch.7024a01211d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91050#discussion_r442370072
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/rav1e/default.nix b/pkgs/tools/video/rav1e/default.nix
> @@ -13,7 +13,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +  postBuild = ''
> +    cargo cbuild --release --frozen --prefix=${placeholder "out"}
> +  '';
> +
> +  postInstall = ''
> +    cargo cinstall --release --frozen --prefix=${placeholder "out"}
> +  '';

Would be better to have this as a hook from `cargo-c` but I don't think we have an extensible abstraction for this yet (though I'm not familiar with our Rust abstractions).

Also: I guess this breaks cross-compilation (if it did work before).
