From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Tue, 22 Aug 2023 12:15:24 +0000
Message-ID: <250626.rc1301554711@nixpkgs.nixlore.dev>
In-Reply-To: <250626.patch.d3ffe62e7c92@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.patch.d3ffe62e7c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1301554711
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -154,15 +141,36 @@ in
> [...]
> +    scope.pkgs // # remove this line to fix cross
> +    scope // {
> +      bin = scope.bin // {
> +        latexindent = lib.findFirst (p: p.tlType == "bin") scope.pkgs.latexindent.pkgs;
> +      };
> +    };
> +
> +in applyOverScope compatFixups texlive

Now that I understand what is going on, I managed to verify that
```nix
lib.last pkgsCross.aarch64-multiplatform.__splicedPackages.texlive.pkgs.a2ping.pkgs
```
does not have its own splices. I assume that the binary containers need to be spliced as well, don't they? So we really need the multi-output to make this work properly.
