From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listFilesRecursive: use local function for recursion
Date: Sun, 16 Oct 2022 17:16:21 +0000
Message-ID: <195837.c1280012865@nixpkgs.nixlore.dev>
In-Reply-To: <195837@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837#issuecomment-1280012865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also useful ...
> 
> ```nix
> {
> 
>   # Get the relative file path of an absolute Nix store path.
>   #
>   # Example:
>   #   storePath: /nix/store/x0klxz8xmxfz0x0pmi3d4c6kr11iwicc-source/build/npm/gyp/yarn.lock
>   #   result: build/npm/gyp/yarn.lock

Not sure how this would be rendered. Many lib functions get rendered into the Nixpkgs manual.

> ```
>   getRelativeStorePath = storePath: (
>     builtins.concatStringsSep "/" (lib.lists.drop 2 (
>       lib.splitString "/" (removePrefixCheck builtins.storeDir storePath)
>     ))
>   );
> ```

Seems useful indeed, but the name sounds like it's going to return a store path. How about `splitStorePath`, which returns `{ storePath = "/nix/store/s0m3h4sh...-name"; subpath = "build/npm/gyp/yarn.lock"; }`.

> ```
>   removePrefixCheck = prefix: str: (
>     assert !(lib.hasPrefix prefix str) ->
> ```

Path prefix checking isn't string prefix checking. You'll want to use something like the following to avoid accidentally allowing substrings of path components: https://github.com/NixOS/nixpkgs/pull/112083/files#diff-c7ec15b333bb1ce2cb8065610ad1952b59fbb0fa244cf272c12b7e020c2fa146R75-R93

I'd like to hold back on adding lib functions of this sort because lazy-trees may give some constraints that - even if the code works - may cause a lazy tree to be overfetched.
