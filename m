From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: #135934 follow-up corrections
Date: Fri, 10 Sep 2021 15:03:34 +0000
Message-ID: <137277.rc706256300@nixpkgs.nixlore.dev>
In-Reply-To: <137277.patch.aea164d298a2@nixpkgs.nixlore.dev>
References: <137277@nixpkgs.nixlore.dev> <137277.patch.aea164d298a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137277#discussion_r706256300
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -273,7 +273,7 @@ let
>          wrapProgram "$out/bin/prisma" \
>            --prefix PRISMA_MIGRATION_ENGINE_BINARY : "${prisma-engines}/bin/migration-engine" \
>            --prefix PRISMA_QUERY_ENGINE_BINARY : "${prisma-engines}/bin/query-engine" \
> -          --prefix PRISMA_QUERY_ENGINE_LIBRARY : "${lib.getLib prisma-engines}/libquery_engine.so.node"
> +          --prefix PRISMA_QUERY_ENGINE_LIBRARY : "${lib.getLib prisma-engines}/libquery_engine.so.node" \

```suggestion
          --prefix PRISMA_QUERY_ENGINE_LIBRARY : "${prisma-engines}/lib/libquery_engine.so.node" \
```
or add a lib output (both not tested)
