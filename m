From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 15:09:52 +0000
Message-ID: <142950.rc736648197@nixpkgs.nixlore.dev>
In-Reply-To: <142950.rc736464528@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.rc736464528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736648197
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mirage-crypto-rng
> +    pecu
> +    prettym
> +    ptime
> +    rosetta
> +    rresult
> +    unstrctrd
> +    uutf

This example is indeed tricky: here two OCaml libraries are packaged together. One is `unstrctrd` and depends on `uutf` only; the other one is `unstrctrd.parser` which also depends on `angstrom`.

For sure `uutf` must be propagated. About `angstrom`, it is up to the maintainer to decide. Think about the users of this `nix` package. Will they use the parser library? Will they be surprised if they need to explicitly depend on `angstrom`? Will they be annoyed to have `angstrom` in their closure even if they don’t use the parser library?
