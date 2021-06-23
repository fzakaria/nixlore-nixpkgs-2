From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Wed, 23 Jun 2021 06:18:23 +0000
Message-ID: <127537.rc656791007@nixpkgs.nixlore.dev>
In-Reply-To: <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev> <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#discussion_r656791007
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/semantics/default.nix b/pkgs/development/coq-modules/semantics/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    { case = "8.5"; out = "8.5.0"; }
> +  ] null;
> +
> +  mlPlugin = true;
> +  extraBuildInputs = (with coq.ocamlPackages; [ num ocamlbuild ]);
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.coq.local --replace "-libs nums" "-use-ocamlfind -package num"

```suggestion
    for p in Make Makefile.coq.local
    do
      substituteInPlace $p --replace "-libs nums" "-use-ocamlfind -package num" || true
    done
```

If you want to fix old versions.
