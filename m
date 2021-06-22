From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Tue, 22 Jun 2021 07:54:25 +0000
Message-ID: <127537.rc655968740@nixpkgs.nixlore.dev>
In-Reply-To: <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev> <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#discussion_r655968740
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/semantics/default.nix b/pkgs/development/coq-modules/semantics/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    { case = "8.8"; out = "8.8.0"; }
> +    { case = "8.7"; out = "8.7.0"; }
> +    { case = "8.6"; out = "8.6.0"; }
> +    { case = "8.5"; out = "8.5.0"; }
> +  ] null;
> +
> +  mlPlugin = true;
> +  extraBuildInputs = (with coq.ocamlPackages; [ ocaml bignum findlib ocamlbuild ]);

```suggestion
  extraBuildInputs = (with coq.ocamlPackages; [ num ocamlbuild ]);
  
    postPatch = ''
    substituteInPlace Makefile.coq.local --replace \
    "-libs nums" "-use-ocamlfind -package num"
  '';
```

Their build script is broken. They assume `nums` is shipped with OCaml, which is no longer true since 4.06 (Fall 2017).
