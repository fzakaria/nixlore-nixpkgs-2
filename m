From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.9 -> 3.4.0
Date: Sat, 03 Oct 2020 16:37:39 +0000
Message-ID: <98816.rc499162498@nixpkgs.nixlore.dev>
In-Reply-To: <98816.rc498752166@nixpkgs.nixlore.dev>
References: <98816@nixpkgs.nixlore.dev> <98816.rc498752166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98816#discussion_r499162498
X-GitHub-Login: hongchangwu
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

> but each user only needs one of them:

That's true on a project level, but I don't think that's a decision we can make at build time. Right now the [logic](https://github.com/ocaml/merlin/blob/7a45a1f99ea88e68b35ad67aa67d4455caa50523/src/kernel/mconfig_dot.ml#L209-L216) is roughly: if `.merlin` files are present, use `dot-merlin-reader`, otherwise use `dune`. So one project may need `dot-merlin-reader`, while another needs `dune`.

I definitely think we should patch the path of `dot-merlin-reader`, because that's not something that a user will likely have on his PATH and the vast majority of projects still use `.merlin` files. For `dune` it is debatable, you can argue if you are building a Dune project, you should already have `dune` on your PATH.
