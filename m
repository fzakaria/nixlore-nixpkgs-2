From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 05 Mar 2023 17:19:09 +0000
Message-ID: <119362.rc1125703230@nixpkgs.nixlore.dev>
In-Reply-To: <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1125703230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -38,16 +38,44 @@ let
> [...]
> +    paths = [ (texmf.outPath + "/doc") ];
> +    extraPrefix = "/share";
> +
> +    pathsToLink = [
> +      "/info"
> +      "/man"
> +    ];
> +  });

```suggestion
  doc = buildEnv {
    name = "${name}-doc";

    paths = [ (texmf.outPath + "/doc") ];
    extraPrefix = "/share";

    pathsToLink = [
      "/info"
      "/man"
    ];
  };
```
