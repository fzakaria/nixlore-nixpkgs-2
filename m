From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 10:55:51 +0000
Message-ID: <176694.rc891072839@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891072839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo_cross.nix b/pkgs/development/compilers/rust/cargo_cross.nix
> @@ -0,0 +1,23 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ln -vs ${pkgsBuildBuild.cargo}/bin/.cargo-wrapped $out/bin/cargo
> +
> +    wrapProgram "$out/bin/cargo" \
> +      --suffix PATH : "${rustc}/bin" \
> +      --set CARGO_HTTP_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt" \
> +      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"

Maybe it would be better to just re-wrap `${pkgsBuildBuild.cargo}/bin/cargo`?  That way you wouldn't need to specify the SSL, which I'm worried would otherwise go out of sync.
