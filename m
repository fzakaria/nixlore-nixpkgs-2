From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 11:59:38 +0000
Message-ID: <135934.c912483270@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-912483270
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the development workflow for nix users would be something like having a shell.nix in the project root, with:
```nix
with import <nixpkgs> {};

mkShell {
    buildInputs = [
        nodejs-14_x
        yarn
        prisma
    ];
    shellHook = ''
        export PRISMA_MIGRATION_ENGINE_BINARY="${pkgs.prisma-engines}/bin/migration-engine"
        export PRISMA_QUERY_ENGINE_BINARY="${pkgs.prisma-engines}/bin/query-engine"
        export PRISMA_INTROSPECTION_ENGINE_BINARY="${pkgs.prisma-engines}/bin/introspection-engine"
        export PRISMA_FMT_BINARY="${pkgs.prisma-engines}/bin/prisma-fmt"
        export PRISMA_QUERY_ENGINE_LIBRARY="${pkgs.prisma-engines}/lib/libquery_engine.so.node"
    '';
}
```
And by either using direnv or launching a nix shell from here, you'd have `prisma` in the scope and you could use the `@prisma/client` that can find the corresponding binaries. What the user must do then is to keep the shell file and their `package.json` in sync. Maybe using flakes would make this easier, but it is highly recommended the Node API part and the cli + client are on the same version.
