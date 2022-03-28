From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 22:27:41 +0000
Message-ID: <164664.c1081215398@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1081215398
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, okay. There are actually 2 issues here :).

1. nixpkgs/master doesn't propagate `ocamlbuild`, so when you run QuickChick it explodes.
2. `ocamlbuild` may look for libraries outside of `nix`, which can be a problem if you are on a regular Linux (or presumably Mac) system with `ocaml` installed.

The issue that I have been trying to fix is actually 2, and 1 was not a problem for me because I was working with 21.11.

Issue 2 is actually caused by `ocamlbuild`. When the `-use-ocamlfind` option is used it calls `ocamlopt` with `ocamlfind ocamlopt`, making things stay in `nix` land. Without this option it uses the `-install-bin-dir` option to determine the path of the `ocaml` binaries... And somehow it's deciding to use `/bin`, which escapes nix:

https://github.com/ocaml/ocamlbuild/blob/master/src/options.ml#L259

This option is used in `find_tool` here: https://github.com/ocaml/ocamlbuild/blob/master/src/options.ml#L49

I believe `Ocamlbuild_where.bindir` defaults to `/bin`, even in `nix`, which is why I'm getting issues with my normal system's installation --- it can actually find the binaries in `/bin`, so `ocamlbuild` uses them instead of the ocaml binaries in the nix store and this causes linking issues.

`Ocamlbuild_where.bindir` is determined by:

https://github.com/ocaml/ocamlbuild/blob/master/configure.make#L92

I believe this might actually an issue with nix's `ocamlbuild` package now. It should make sure `OCAMLBUILD_BINDIR`, `OCAMLBUILD_LIBDIR` and `OCAMLBUILD_MANDIR` are all set appropriately when being built... It *seems* like it should do this:

https://github.com/NixOS/nixpkgs/blob/21.11/pkgs/development/tools/ocaml/ocamlbuild/default.nix#L26

But maybe there's an issue there, or maybe `/bin` is getting picked up somewhere else. Maybe it has to do with `OCAMLBUILD_DESTDIR`... Anyway, I'm spent and I'll look into this later, but if this gives anybody any ideas, have at it :).

P.S. I've asked around and it seems like `nix build` uses linux namespaces to sandbox things, and `nix develop` doesn't. This must be why `nix build ".#brokenQC"` was working for me earlier --- the sandbox presumably hides my `/bin` from ocamlbuild.
