From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Wed, 01 Feb 2023 18:03:26 +0000
Message-ID: <170664.c1412495203@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1412495203
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a project that depends on `ocamlPackages_4_x.graphql-cohttp` where `x` is different than `ocamlPackages.ocaml.version` I want to avoid bringing in 2 OCaml compilers.

The issue is also in the other sense: ocaml5.0.0-mirage-block-unix-2.14.2 depends on opaline which is build by default with ocaml4.14

Most package that use dune use the dune of ocamlPackages. So this change look good.

Dune is defined inside ocamlPackages, could we define opaline the same way so we can avoid double inclusion ? I understand that opaline is top-level package because the behavior doesn't depends on ocaml version but it does imply more package to be build which is not specially optimal.
