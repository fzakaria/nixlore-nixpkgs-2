From: "sethmiller" <sethmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 4.6.0 -> 4.6.1
Date: Tue, 29 Nov 2022 17:25:49 +0000
Message-ID: <201285.rc1035051579@nixpkgs.nixlore.dev>
In-Reply-To: <201285.rc1027179957@nixpkgs.nixlore.dev>
References: <201285@nixpkgs.nixlore.dev> <201285.rc1027179957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201285#discussion_r1035051579
X-GitHub-Login: sethmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -13,7 +13,7 @@
>  # function correctly.
>  rustPlatform.buildRustPackage rec {
>    pname = "prisma-engines";
> -  version = "4.6.0";
> +  version = "4.6.1";
>  
>    src = fetchFromGitHub {

Yeah, I don't get it either. My working theory is that I did something wrong but it seems like if I set up test wrong it be consistently wrong. I tested with 4.5.0, this PR, and my 4.6.1 change. 4.5.0 and mine worked, this PR didn't.

This was my test script ran with `nix-shell`
```nix
with (import <unstable> {});
let
     prisma_4_6_1 = import (builtins.fetchGit {
         # Descriptive name to make the store path easier to identify
         name = "my-old-revision";
         url = "https://github.com/sethmiller/nixpkgs/";
         ref = "refs/heads/prisma-4-6-1";
         rev = "32f1d6b441e302b75a90e787f54262c540ae8c66"; # My commit sha
     }) {};

     pe = prisma_4_6_1.prisma-engines;
in
mkShell {
  buildInputs = [
    nodejs_latest
    pe
  ];
  shellHook = ''
      mkdir -p .nix-node
      export NODE_PATH=$PWD/.nix-node
      export NPM_CONFIG_PREFIX=$PWD/.nix-node
      export PATH=$NODE_PATH/bin:$PATH
      export PRISMA_MIGRATION_ENGINE_BINARY="${pe}/bin/migration-engine"
      export PRISMA_QUERY_ENGINE_BINARY="${pe}/bin/query-engine"
      export PRISMA_INTROSPECTION_ENGINE_BINARY="${pe}/bin/introspection-engine"
      export PRISMA_FMT_BINARY="${pe}/bin/prisma-fmt"
      export PRISMA_QUERY_ENGINE_LIBRARY="${pe}/lib/libquery_engine.node"
  '';
}
```
