From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.9 -> 3.4.0
Date: Fri, 02 Oct 2020 10:53:44 +0000
Message-ID: <98816.rc498752166@nixpkgs.nixlore.dev>
In-Reply-To: <98816.patch.e3467bd1cb4d@nixpkgs.nixlore.dev>
References: <98816@nixpkgs.nixlore.dev> <98816.patch.e3467bd1cb4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98816#discussion_r498752166
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
> @@ -1,17 +1,22 @@
> [...]
> +  minimumOCamlVersion = "4.02.3";
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      dot_merlin_reader = "${dot-merlin-reader}/bin/dot-merlin-reader";
> +      dune = "${dune_2}/bin/dune";
> +    })

What’s the rationale for this patch? IIUC, `merlin` uses either `dune` or `dot-merlin-reader` depending on the development environment: it should be able to find them in the PATH when needed.
