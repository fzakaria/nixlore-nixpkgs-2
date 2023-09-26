From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 21:27:24 +0000
Message-ID: <250805.rc1337801979@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337801979
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -1,55 +1,111 @@
> [...]
> +          tlDeps = p.tlDeps or [ ];
> +        };
> +      in
> +      # texlive.combine: the wrapper already resolves all dependencies
> +      if __fromCombineWrapper then requiredTeXPackages null else
> +        builtins.catAttrs "p" (builtins.genericClosure {
> +          startSet = map keySet runtime.right;
> +          operator = s: map keySet s.tlDeps;

```suggestion
          operator = s: map keySet s.tlDeps or (s.requiredTeXPackages or (_: [ ]) tl);
```
forgot to actually implement `requiredTeXPackages`
