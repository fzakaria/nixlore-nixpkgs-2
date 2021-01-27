From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Wed, 27 Jan 2021 13:47:47 +0000
Message-ID: <110787.c768296473@nixpkgs.nixlore.dev>
In-Reply-To: <110787@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#issuecomment-768296473
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz @Infinisil i tried implementing `cartesianProductOfSets` in terms of `crossLists` and with the help of a colleague came up with:


```nix
  cartesianProductOfSets = set:
    let
      extendSetOrFunction = setOrFunction: attrName:
        if builtins.isFunction setOrFunction
        then a: extendSetOrFunction (setOrFunction a) attrName
        else a: setOrFunction // { ${attrName} = a; };
    in
    pkgs.lib.crossLists
      (pkgs.lib.foldl extendSetOrFunction { } (builtins.attrNames set))
      (builtins.attrValues set);
```

not sure how much better this is.
