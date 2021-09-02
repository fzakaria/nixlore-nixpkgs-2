From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 09:45:05 +0000
Message-ID: <135934.rc700925192@nixpkgs.nixlore.dev>
In-Reply-To: <135934.rc700921619@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.rc700921619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r700925192
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -297,6 +297,17 @@ let
> [...]
> +    prisma = super.prisma.override {
> +      nativeBuildInputs = [ pkgs.makeWrapper ];
> +      postInstall = ''
> +        wrapProgram "$out/bin/prisma" \
> +          --prefix PRISMA_MIGRATION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/migration-engine" \
> +          --prefix PRISMA_QUERY_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/query-engine" \
> +          --prefix PRISMA_INTROSPECTION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/introspection-engine" \
> +          --prefix PRISMA_FMT_BINARY : "${pkgs.prisma-engines}/bin/prisma-fmt"

I'm also thinking, the VSCode extension uses the `prisma-fmt` (for now). We're quite soon just getting rid of it and compiling a better version as WASM, but for now if you use the VSCode extension, it should have a working `prisma-fmt` somewhere available.
