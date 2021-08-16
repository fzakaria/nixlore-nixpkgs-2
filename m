From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 12:17:17 +0000
Message-ID: <133621.rc689484922@nixpkgs.nixlore.dev>
In-Reply-To: <133621.rc689452422@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.rc689452422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689484922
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

ah, nice, while I have you here. Maybe you know whats wrong with this error: my patch fixes it, but I'm not sure it does make any sense (since the local defined mapKeys is now unused):
```
src-lib/Data/HashMap/Strict/Extended.hs:10:5: error:
    Ambiguous occurrence ‘mapKeys’
    It could refer to
       either ‘M.mapKeys’,
              imported from ‘Data.HashMap.Strict’ at src-lib/Data/HashMap/Strict/Extended.hs:20:1-41
              (and originally defined in ‘Data.HashMap.Internal’)
           or ‘Data.HashMap.Strict.Extended.mapKeys’,
              defined at src-lib/Data/HashMap/Strict/Extended.hs:69:1
   |
10 |   , mapKeys
   |     ^^^^^^^
   ```
