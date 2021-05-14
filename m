From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 10:40:29 +0000
Message-ID: <122322.rc632442506@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632442506
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,57 @@
> [...]
> +    mkdir -p $out/bin
> +  '';
> +
> +  postInstall = ''
> +    # Always append a ':' to the prefix since TEXINPUTS expects
> +    # one at the end to include the default path
> +    wrapProgram $out/bin/euktoeps \
> +      --prefix TEXINPUTS : "$tex/tex/latex/eukleides:" \

```suggestion
      --set-default TEXINPUTS : \
      --prefix TEXINPUTS : "$tex/tex/latex/eukleides" \
```
Does this work, by any chance? Otherwise you may get an extra `::` in the middle of `TEXINPUTS`.
