From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 10:45:14 +0000
Message-ID: <209375.rc1069233229@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069233229
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +        # Fast happy path in case all roots are the same
> +        if all (dec: dec.root == first.root) deconstructed then first.root
> +        # Slower sad path when that's not the case and we need to throw an error
> +        else let
> +          trigger = foldl'
> +            (skip: dec:
> +              if dec.root == first.root then skip
> +              else throw "lib.path.difference: Path ${first.name} = ${toString first.value} (root ${toString first.root}) has a different filesystem root than path ${toString dec.name} = ${toString dec.value} (root ${toString dec.root})")

```suggestion
              else throw ''
                lib.path.difference: Filesystem roots must be the same for all paths, but paths with different roots were given:
                  ${first.name} = ${toString first.value} (root ${toString first.root})
                  ${toString dec.name} = ${toString dec.value} (root ${toString dec.root})
                '')
```
