From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 27 Aug 2021 23:23:22 +0000
Message-ID: <135934.rc697763146@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r697763146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -297,6 +297,18 @@ let
> [...]
> +        postInstall = ''
> +          wrapProgram "$out/bin/prisma" \
> +            --prefix PRISMA_MIGRATION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/migration-engine" \
> +            --prefix PRISMA_QUERY_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/query-engine" \
> +            --prefix PRISMA_INTROSPECTION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/introspection-engine" \
> +            --prefix PRISMA_FMT_BINARY : "${pkgs.prisma-engines}/bin/prisma-fmt"
> +        '';
> +      };

```suggestion
    prisma = super.prisma.override {
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postInstall = ''
        wrapProgram "$out/bin/prisma" \
          --prefix PRISMA_MIGRATION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/migration-engine" \
          --prefix PRISMA_QUERY_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/query-engine" \
          --prefix PRISMA_INTROSPECTION_ENGINE_BINARY : "${pkgs.prisma-engines}/bin/introspection-engine" \
          --prefix PRISMA_FMT_BINARY : "${pkgs.prisma-engines}/bin/prisma-fmt"
      '';
    };
```
