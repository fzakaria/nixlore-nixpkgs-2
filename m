From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh the Ocaml package examples; document `useDune2`
Date: Mon, 21 Jun 2021 01:46:04 +0000
Message-ID: <127520.rc655025977@nixpkgs.nixlore.dev>
In-Reply-To: <127520.patch.3529667a75d0@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev> <127520.patch.3529667a75d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520#discussion_r655025977
X-GitHub-Login: superherointj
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

`with lib;` is a better pattern here IMO.
