From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Thu, 26 Aug 2021 09:22:57 +0000
Message-ID: <135707.rc696453175@nixpkgs.nixlore.dev>
In-Reply-To: <135707.rc696340926@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.rc696340926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696453175
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -1,36 +1,63 @@
> [...]
> 
>    nativeBuildInputs = [ makeWrapper installShellFiles ];
> 
>    buildInputs = with ocamlPackages; [
> -    z3 ocaml findlib batteries menhir menhirLib stdint
> -    zarith camlp4 yojson pprint
> -    ulex ocaml-migrate-parsetree process ppx_deriving ppx_deriving_yojson ocamlbuild
> +    z3

I would not rely on such a mechanism since it is not obvious. I think it would be better to have something of the form `buildInput = [ ... ] ++ with ocamlPackages; [ ... ];` to improve readability.
