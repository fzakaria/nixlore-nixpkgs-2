From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 06 Mar 2022 19:39:21 +0000
Message-ID: <162745.rc820277654@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc820265044@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc820265044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r820277654
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -2,7 +2,8 @@
>  
>  { pname, version, nativeBuildInputs ? [], enableParallelBuilding ? true, ... }@args:
>  
> -let Dune = if args.useDune2 or false then dune_2 else dune_1; in
> +# Force dune2 with OCaml >= 4.12
> +let Dune = if args.useDune2 or (lib.versionAtLeast ocaml.version "4.12") then dune_2 else dune_1; in

The point is that dune 1 isn't supported on ocaml >= 4.12. This change unblocks some packages that didn't build before on newer versions
