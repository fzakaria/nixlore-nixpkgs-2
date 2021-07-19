From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphql=5Fppx:_1.0.1_=E2=86=92_1.?= =?utf-8?q?2.0?=
Date: Mon, 19 Jul 2021 07:57:52 +0000
Message-ID: <130475.c882330229@nixpkgs.nixlore.dev>
In-Reply-To: <130475@nixpkgs.nixlore.dev>
References: <130475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130475#issuecomment-882330229
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you Théo for your tests and comments. The non-propagation of `reason` and `ppxlib` has been done on purpose. Here is my reasoning.

If you build a library A using `graphql_ppx` (and the corresponding syntax additions), the (generated) code of this library will depend on the runtime (graphql_ppx.graphql_ppx_runtime); therefore the package of library A will have to propagate `graphql_ppx`.

However, when building a library B on top of library A but without using the syntax extensions from `graphql_ppx`, there is no need for `reason` nor `ppxlib`.

I believe that `reason` (and `ppxlib`) is not a real “transitive reverse-dependency” of `graphql_ppx`: only the direct users of `graphql_ppx` will need it (authors of A), not the users who come later in the dependency chain (authors of B).

Unless the authors of `graphql_ppx` split their libraries into smaller packages (in the dune/ocamlfind sense), the precise dependency graph cannot be precisely described in `nixpkgs`. So I had to make a choice (and I usually prefer to propagate less).

What do you think? (I may be wrong).
