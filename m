From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sun, 20 Jun 2021 15:22:45 +0000
Message-ID: <126703.c864570612@nixpkgs.nixlore.dev>
In-Reply-To: <126703@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#issuecomment-864570612
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks Frama-C. Please add `stdlib-shims` to its run-time dependencies.

Something odd is happening, `ocamlgraph` package is not exposing `stdlib-shims`. It is listed on `propagatedBuildInputs`.

$ nix build .#ocamlPackages.ocamlgraph
$ ls ./result/lib/ocaml/4.12.0/site-lib/
Only lists `ocamlgraph`.

Is this expected?
