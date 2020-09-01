From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 16:08:36 +0000
Message-ID: <95369.c684966601@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-684966601
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is really interesting, it seems my work only applies to the executable, but the libraries I touched do not build on their own neither in ghc88 or ghc810 (for different reasons):

`nix-build -A haskell.packages.ghc8101graphql-engine`
gives
```
[169 of 187] Compiling Hasura.GraphQL.Execute.LiveQuery.Poll ( src-lib/Hasura/GraphQL/Execute/LiveQuery/Poll.hs, dist/build/Hasura/GraphQL/Execute/LiveQuery/Poll.p_o )

src-lib/Hasura/GraphQL/Execute/LiveQuery/Poll.hs:57:1: error:
    Could not find module ‘GHC.AssertNF’
    Perhaps you haven't installed the profiling libraries for package ‘ghc-heap-view-0.6.2’?
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
57 | import           GHC.AssertNF
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
but
`nix-build -A hasura-graphql-engine`
gives
```
/nix/store/wrc35jvllm3d4lpc6djzrvwif0q4lvy0-graphql-engine-1.3.1-beta1
```
