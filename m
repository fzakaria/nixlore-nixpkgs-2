From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Mon, 17 Aug 2020 22:01:56 +0000
Message-ID: <95446.rc471799250@nixpkgs.nixlore.dev>
In-Reply-To: <95446.patch.fa30c9abed61@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.patch.fa30c9abed61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r471799250
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -115,8 +115,21 @@ rec {
> [...]
> -          in throw "The option `${showOption prefix}' defined in `${file}' does not exist."
> +          let
> +            inherit (head merged.unmatchedDefns) file prefix;
> +            filteredSet = builtins.removeAttrs (attrByPath (sublist 0 (length prefix - 1) prefix) {} options)
> +              [ "_module" ];
> +            baseMsg = "The option `${showOption (prefix)}' defined in `${file}' does not exist.";
> +          in
> +            if filteredSet == {}

After testing this a bit, I'm noticing that the error can trigger in other scenarios too, e.g. in a standard NixOS module (not a submodule) that looks like
```nix
{
  options.foo = {};
  config.foo.bar = {};
}
```

In such a case, seeing the error might be more confusing.

So instead I suggest to change this condition to just check whether there are _any_ options at all:
```suggestion
            if attrNames options == [ "_module" ]
```

This still triggers if no options are defined in the `submodule`, but it won't trigger in the above example.
