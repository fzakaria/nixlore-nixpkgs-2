From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 13:31:33 +0000
Message-ID: <133621.rc689540214@nixpkgs.nixlore.dev>
In-Reply-To: <133621.rc689452422@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.rc689452422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689540214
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

sadly it doesn't seem to be that easy:
```
src-lib/Data/HashMap/Strict/Extended.hs:25:14: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
25 | catMaybes :: HashMap k (Maybe v) -> HashMap k v
   |              ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:25:37: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
25 | catMaybes :: HashMap k (Maybe v) -> HashMap k v
   |                                     ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:28:56: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
28 | fromListOn :: (Eq k, Hashable k) => (v -> k) -> [v] -> HashMap k v
   |                                                        ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:32:51: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
32 | unionsAll :: (Eq k, Hashable k, Foldable t) => t (HashMap k v) -> HashMap k (NonEmpty v)
   |                                                   ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:32:67: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
32 | unionsAll :: (Eq k, Hashable k, Foldable t) => t (HashMap k v) -> HashMap k (NonEmpty v)
   |                                                                   ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:41:65: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
41 | groupOn :: (Eq k, Hashable k, Foldable t) => (v -> k) -> t v -> HashMap k [v]
   |                                                                 ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:44:67: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
44 | groupOnNE :: (Eq k, Hashable k, Foldable t) => (v -> k) -> t v -> HashMap k (NonEmpty v)
   |                                                                   ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:47:77: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
47 | differenceOn :: (Eq k, Hashable k, Foldable t) => (v -> k) -> t v -> t v -> HashMap k v
   |                                                                             ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:51:34: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
51 | lpadZip :: (Eq k, Hashable k) => HashMap k a -> HashMap k b -> HashMap k (Maybe a, b)
   |                                  ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:51:49: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
51 | lpadZip :: (Eq k, Hashable k) => HashMap k a -> HashMap k b -> HashMap k (Maybe a, b)
   |                                                 ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:51:64: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
51 | lpadZip :: (Eq k, Hashable k) => HashMap k a -> HashMap k b -> HashMap k (Maybe a, b)
   |                                                                ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:68:51: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
68 | mapKeys :: (Ord k2, Hashable k2) => (k1 -> k2) -> HashMap k1 a -> HashMap k2 a
   |                                                   ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:68:67: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
68 | mapKeys :: (Ord k2, Hashable k2) => (k1 -> k2) -> HashMap k1 a -> HashMap k2 a
   |                                                                   ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:78:70: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
78 | unionsWith :: (Foldable f, Hashable k, Ord k) => (a -> a -> a) -> f (HashMap k a) -> HashMap k a
   |                                                                      ^^^^^^^

src-lib/Data/HashMap/Strict/Extended.hs:78:86: error:
    Not in scope: type constructor or class ‘HashMap’
    Perhaps you meant ‘M.HashMap’ (imported from Data.HashMap.Strict)
   |
78 | unionsWith :: (Foldable f, Hashable k, Ord k) => (a -> a -> a) -> f (HashMap k a) -> HashMap k a
   |                                                                                      ^^^^^^^
   ```
