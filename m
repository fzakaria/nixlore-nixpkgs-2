From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.9 -> 3.4.0
Date: Sat, 03 Oct 2020 00:22:35 +0000
Message-ID: <98816.rc499096236@nixpkgs.nixlore.dev>
In-Reply-To: <98816.rc498752166@nixpkgs.nixlore.dev>
References: <98816@nixpkgs.nixlore.dev> <98816.rc498752166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98816#discussion_r499096236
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

This ensures that `merlin` is able to find `dune` or `dot-merlin-reader` even if they are not on the PATH (e.g. if the user only has `merlin` in `systemPackages`).

Both `dot-merlin-merlin` and `dune` are runtime dependencies of `merlin`.  As far as I understand runtime dependencies of executable needs [special handling](https://discourse.nixos.org/t/runtime-dependency-on-an-executable/1759) in Nix, either by patching the source or wrapping the executable.
