From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Wed, 05 Oct 2022 21:37:55 +0000
Message-ID: <194417.rc988375961@nixpkgs.nixlore.dev>
In-Reply-To: <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev> <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#discussion_r988375961
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ocamlbuild
> +  ];
> +
> +  propagatedBuildInputs = with ocamlPackages; [
> +    lablgtk
> +    ocamlgraph
> +  ];
> +

Nitpick: files in `lib` have the executable bit toggled. I think it would be better to remove it with something like this:
```suggestion

  postInstall = ''
    find -type f $out/lib/heptagon -exec chmod -x {} \;
  ''

```
