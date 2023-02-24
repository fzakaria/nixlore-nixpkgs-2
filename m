From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `runTest` if a different `specialArgs` is required per node
Date: Fri, 24 Feb 2023 14:02:53 +0000
Message-ID: <218006.c1443725476@nixpkgs.nixlore.dev>
In-Reply-To: <218006@nixpkgs.nixlore.dev>
References: <218006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218006#issuecomment-1443725476
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could get the name from a new attrsOf, and then have nodes be like
```nix
  nodes = mkOption {
    type = dependentAttrsOf (name: submoduleWith { specialArgs = config.node.makeSpecialArgs name; /*...*/ });
```
```nix
    dependentAttrsOf = elemTypeFn:
    let
      # Only suitable for documentation
      staticElemType = elemTypeFn "<name>";
    in mkOptionType rec {
      name = "lazyAttrsOf";
      description = "lazy attribute set of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") staticElemType}";
      descriptionClass = "composite";
      check = isAttrs;
      merge = loc: defs:
        zipAttrsWith (name: defs:
          let merged = mergeDefinitions (loc ++ [name]) (elemTypeFn name) defs;
          # mergedValue will trigger an appropriate error when accessed
          in merged.optionalValue.value or (elemTypeFn name).emptyValue.value or merged.mergedValue
        )
        # Push down position info.
        (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
      emptyValue = { value = {}; };
      getSubOptions = prefix: staticElemType.getSubOptions (prefix ++ ["<name>"]);
      getSubModules = staticElemType.getSubModules;
      substSubModules = m: dependentAttrsOf (name: (elemTypeFn name).substSubModules m);
      functor = (defaultFunctor name) // { wrapped = elemTypeFn; };
      nestedTypes.elemType = staticElemType;
    };

```
