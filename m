From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 09:40:04 +0000
Message-ID: <135934.rc700921619@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r700921619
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

The next version (hopefully) will set the Node API to be the default interface for the Query Engine. You want to add that variable too to the wrapping:

```bash
--prefix PRISMA_QUERY_ENGINE_LIBRARY : "${pkgs.prisma-engines}/lib/libquery_engine.so.node"
```

This is a bit tricky, due to it being named `libquery_engine.dylib.node` on macOS and `query_engine.dll.node` on Windows. But without having it the Prisma Client will not start if (for now) the `nApi` preview feature is turned on, and from the next version forward it will just not work at all.
