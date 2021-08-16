From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 12:08:44 +0000
Message-ID: <133621.rc689479398@nixpkgs.nixlore.dev>
In-Reply-To: <133621.rc689452422@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.rc689452422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689479398
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1293,23 +1293,19 @@ self: super: {
> [...]
>    }) (drv: {
> -     # version in cabal file is invalid
> -     version = "1.3.1-beta1";
> -     # hasura needs VERSION env exported during build
> -     preBuild = "export VERSION=1.3.1-beta1";
> -  }));
> +    patches = [ ./patches/graphql-engine-mapkeys.patch ];
> +    isLibrary = false;

so, this is the error: 
```
src-lib/Hasura/Backends/BigQuery/Types.hs:401:3: error:
    parse error on input ‘deriving’
    |
401 |   deriving (Eq, Ord, Show, Generic, Data, Lift)
    |   ^^^^^^^^
```
