From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 10:48:43 +0000
Message-ID: <194207.rc991152912@nixpkgs.nixlore.dev>
In-Reply-To: <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991152912
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -16,6 +16,18 @@ let
> [...]
> +      (foldl'
> +        (final: override: pkgs:
> +          let
> +            final' = final pkgs;
> +          in final' // (override.value (pkgs // final')))
> +        (const {}));
> +  };
> +

Could you move this to `lib/types.nix` and add a comment like

```nix
# EXPERIMENTAL
# Known issue:
# Overrides composition does not compose symmetrically, exposing the arbitrary
# nature of module `imports` ordering in a potentially harmful manner.
# TODO
#  - Restrict override composition by `throw`-ing when any two layers contain the
#    same attribute name, which may create an `imports` ordering dependency.
#    (a layer is the result of applying one or more override functions)
#  - Apply this restriction only to unordered layers, which means layers that
#    have the same `mkOrder` number.
#  - Document this type in the NixOS manual
```

Moving it allows us to test the code and assert some of its properties.
We already have a few test cases for types in `lib/tests/modules.sh`.
One question that a test case can easily answer is in which order the layers are composed.
It must not be the reverse direction of `overlays`.
