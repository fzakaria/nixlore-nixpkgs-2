From: "gmfawcett" <gmfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh the Ocaml package examples; document `useDune2`
Date: Mon, 21 Jun 2021 15:52:44 +0000
Message-ID: <127520.rc655506503@nixpkgs.nixlore.dev>
In-Reply-To: <127520.rc655025977@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev> <127520.rc655025977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520#discussion_r655506503
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
> @@ -4,60 +4,83 @@ OCaml libraries should be installed in `$(out)/lib/ocaml/${ocaml.version}/site-l
> [...]
> +  checkInputs = [ alcotest ppx_let ];
> +  buildInputs = [ ocaml-syntax-shims ];
>    propagatedBuildInputs = [ bigstringaf result ];
> -  doCheck = true;
> +  doCheck = lib.versionAtLeast ocaml.version "4.05";
>  
> -  meta = with lib; {
> +  meta = {

If we're going to use these two packages as examples, I'm thinking we should make the actual packages use `with lib` and the other changes recommended by @vbgl.  Then in future, it will always be a copy/paste from the `angstrom/default.nix` into the manual (and could possibly be automated). What do you think?
