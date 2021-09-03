From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 18:24:27 +0000
Message-ID: <135934.rc702090495@nixpkgs.nixlore.dev>
In-Reply-To: <135934.rc700921619@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.rc700921619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r702090495
X-GitHub-Login: Pamplemousse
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

I don't use VSCode, and I have no ideas how the extensions are packaged in `nixpkgs`.
I will leave it aside for now, it can go in a separate PR.
