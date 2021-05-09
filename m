From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sun, 09 May 2021 14:20:40 +0000
Message-ID: <122322.rc628897100@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r628897100
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
> +    make PREFIX=$out install
> +    mv $out/share/texmf/tex $tex
> +    ln -s "$tex" "$out/share/texmf/tex"
> +
> +    runHook postInstall
> +  '';
> +
> +  outputs = [ "out" "tex" ];

```suggestion
  outputs = [ "out" "doc" "tex" ];
```
because I mentioned `$doc` in my `substituteInPlace` suggestion. Adding the `doc` output is just finessing the derivation more than anything.
