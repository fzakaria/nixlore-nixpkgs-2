From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 15:14:25 +0000
Message-ID: <133621.rc689626559@nixpkgs.nixlore.dev>
In-Reply-To: <133621.rc689452422@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.rc689452422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689626559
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

already had a similiar idea:
```
rc-lib/Data/HashMap/Strict/Extended.hs:30:16: error:
    • Variable not in scope: fromList :: [(k, v)] -> HashMap k v
    • Perhaps you meant one of these:
        ‘M.fromList’ (imported from Data.HashMap.Strict),
        ‘fromListOn’ (line 30)
      Perhaps you want to add ‘fromList’ to one of these import lists:
        ‘Data.List.NonEmpty’ (src-lib/Data/HashMap/Strict/Extended.hs:23:1-52)
        ‘Data.HashMap.Strict’ (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46)
   |
30 | fromListOn f = fromList . Prelude.map (\v -> (f v, v))
   |                ^^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:34:31: error:
    • Variable not in scope:
        unionWith
          :: (a1 -> a1 -> a1)
             -> HashMap k (NonEmpty v)
             -> HashMap k (NonEmpty v)
             -> HashMap k (NonEmpty v)
    • Perhaps you meant one of these:
        ‘M.unionWith’ (imported from Data.HashMap.Strict),
        ‘unionsWith’ (line 80)
      Perhaps you want to add ‘unionWith’ to the import list
      in the import of ‘Data.HashMap.Strict’
      (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46).
   |
34 | unionsAll = F.foldl' (\a b -> unionWith (<>) a (fmap (:|[]) b)) M.empty
   |                               ^^^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:70:13: error:
    • Variable not in scope: fromList :: b1 -> HashMap k2 a
    • Perhaps you meant one of these:
        ‘M.fromList’ (imported from Data.HashMap.Strict),
        ‘fromListOn’ (line 30)
      Perhaps you want to add ‘fromList’ to one of these import lists:
        ‘Data.List.NonEmpty’ (src-lib/Data/HashMap/Strict/Extended.hs:23:1-52)
        ‘Data.HashMap.Strict’ (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46)
   |
70 | mapKeys f = fromList . foldrWithKey (\k x xs -> (f k, x) : xs) []
   |             ^^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:70:24: error:
    • Variable not in scope:
        foldrWithKey
          :: (k1 -> b0 -> [(k2, b0)] -> [(k2, b0)])
             -> [a0] -> HashMap k1 a -> b1
    • Perhaps you meant one of these:
        ‘M.foldrWithKey’ (imported from Data.HashMap.Strict),
        ‘M.foldlWithKey’ (imported from Data.HashMap.Strict),
        ‘M.foldrWithKey'’ (imported from Data.HashMap.Strict)
      Perhaps you want to add ‘foldrWithKey’ to the import list
      in the import of ‘Data.HashMap.Strict’
      (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46).
   |
70 | mapKeys f = fromList . foldrWithKey (\k x xs -> (f k, x) : xs) []
   |                        ^^^^^^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:81:15: error:
    • Variable not in scope:
        unionWith
          :: (a -> a -> a) -> HashMap k a -> HashMap k a -> HashMap k a
    • Perhaps you meant one of these:
        ‘M.unionWith’ (imported from Data.HashMap.Strict),
        ‘unionsWith’ (line 80)
      Perhaps you want to add ‘unionWith’ to the import list
      in the import of ‘Data.HashMap.Strict’
      (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46).
   |
81 |   = F.foldl' (unionWith f) empty ts
   |               ^^^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:81:28: error:
    • Variable not in scope: empty :: HashMap k a
    • Perhaps you meant one of these:
        ‘M.empty’ (imported from Data.HashMap.Strict),
        ‘mempty’ (imported from Prelude)
      Perhaps you want to add ‘empty’ to the import list in the import of
      ‘Data.HashMap.Strict’
      (src-lib/Data/HashMap/Strict/Extended.hs:21:1-46).
   |
81 |   = F.foldl' (unionWith f) empty ts
   |                            ^^^^^
   ```
