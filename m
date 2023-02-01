From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Wed, 01 Feb 2023 19:46:12 +0000
Message-ID: <170664.c1412629760@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1412629760
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO the current design is strictly better.

See the globally pinned issue:
https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336839171

And opaline take a package set
https://github.com/NixOS/nixpkgs/blob/c6fd903606866634312e40cceb2caee8c0c9243f/pkgs/development/tools/ocaml/opaline/default.nix#L1

Unless I am misunderstanding we will need to change the current design. It is either non explicit (so against the goal of nix ?), non-cross compilation friendly.

One advantage of the current design is that only one version is built by hydra, so one variant of ocaml get also cached by hydra. In the described scenario we will need to build another variant (ocamlPackages_4_x.ocaml). So we are storing two compiler to avoid rebuilding a 2Mo package that should be quick to compile (only fives .ml for ocaml-crunch and one for opaline). Re-building should be as fast as fetching ocaml-crunch/opaline and should be more space efficient. We can keep the top-level attribute (like dune) for binary cache entry so we get the best of both world.
