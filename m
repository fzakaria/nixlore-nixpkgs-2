From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a bunch of Jane Street OCaml packages at 0.13
Date: Thu, 22 Oct 2020 18:51:16 +0000
Message-ID: <101124.rc510384137@nixpkgs.nixlore.dev>
In-Reply-To: <101124.rc509903134@nixpkgs.nixlore.dev>
References: <101124@nixpkgs.nixlore.dev> <101124.rc509903134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101124#discussion_r510384137
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sexp/default.nix b/pkgs/tools/misc/sexp/default.nix
> @@ -0,0 +1,19 @@
> +{ ocamlPackages }:
> +
> +with ocamlPackages;
> +
> +janePackage {
> +  pname = "sexp";
> +  hash = "0cqp6syc4ap2nxgg1mvwwz2pmib48kp3gigzpjwh20wr38qq0p1r";
> +  propagatedBuildInputs = [

sexp also provides a sexp_app library which is pretty useful.  It looks like it's not exposed as a `public_library` in the dune file, so that's unfortunate.  Should I switch it to use `buildInputs` instead?
