From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.0.0 -> 5.2.0
Date: Mon, 14 Aug 2023 15:46:38 +0000
Message-ID: <249148.rc1293653673@nixpkgs.nixlore.dev>
In-Reply-To: <249148.patch.11462274e13a@nixpkgs.nixlore.dev>
References: <249148@nixpkgs.nixlore.dev> <249148.patch.11462274e13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249148#discussion_r1293653673
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -367,12 +367,11 @@ final: prev: {
> [...]
>        url = "https://registry.npmjs.org/prisma/-/prisma-${version}.tgz";
> -      hash = "sha256-0NxYp+W2KbR3xEV2OCXCIL3RqkvLfJHNKgl/PxapVbI=";
> +      hash = "sha256-gikKT2iUdSb7/qOpJNiukbm35ggLcI2Y24uuGIqpSbE=";
>      };
>      postInstall = with pkgs; ''
>        wrapProgram "$out/bin/prisma" \
>          --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \
> -        --set PRISMA_MIGRATION_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \

Deprecated env var, not necessary anymore (it's now covered by `PRISMA_SCHEMA_ENGINE_BINARY` above).
