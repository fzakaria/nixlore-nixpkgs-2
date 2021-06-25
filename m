From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Fri, 25 Jun 2021 15:00:19 +0000
Message-ID: <126721.rc658832423@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658516812@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658516812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658832423
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +  propagatedBuildInputs = [
> +    bz2
> +    camlzip
> +    ocaml_extlib
> +    ocamlgraph
> +    stdlib-shims
> +  ];

Initially I was propagating everything. After you hinted to not do this, I started propagating nothing unless something downstream would error. The packages I have moved to propagated are the ones that showed up on downstream errors so far. I still haven't mastered the `ocamlfind` method to solve this problem. I honestly don't know in advance what to propagate or not. Just now, I have moved packages to propagated as Antonio did. But I've just seen your comment on `parmap` so I moved it back.
