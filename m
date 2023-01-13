From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 10:50:30 +0000
Message-ID: <209375.rc1069238284@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069238284
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +            (skip: dec:
> +              if dec.root == first.root then skip
> +              else throw "lib.path.difference: Path ${first.name} = ${toString first.value} (root ${toString first.root}) has a different filesystem root than path ${toString dec.name} = ${toString dec.value} (root ${toString dec.root})")
> +            null
> +            deconstructed;
> +          fallbackAbort =
> +            abort "lib.path.difference: This should never happen and indicates a bug! Some paths don't have the same filesystem root but it couldn't be found!";
> +        in seq trigger fallbackAbort;

See https://github.com/NixOS/nixpkgs/pull/209099/files#r1068735673
```suggestion
          fallback =
            abort ''

              lib.path.difference: Some paths don't have the same filesystem root but it couldn't be identified.
              
              This should never happen and indicates a bug!
              Please open an issue: https://github.com/NixOS/nixpkgs/issues/new/choose
              Attach the error output and ping @infinisil and @fricklerhandwerk.
            '';
        in seq inspect fallback;
```
