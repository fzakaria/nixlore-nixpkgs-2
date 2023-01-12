From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megam: add darwin support
Date: Thu, 12 Jan 2023 19:59:13 +0000
Message-ID: <209898.rc1068587653@nixpkgs.nixlore.dev>
In-Reply-To: <209898.rc1067671456@nixpkgs.nixlore.dev>
References: <209898@nixpkgs.nixlore.dev> <209898.rc1067671456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209898#discussion_r1068587653
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
> @@ -12,11 +12,17 @@ stdenv.mkDerivation {
> [...]
>  
> -  makeFlags = [ "CAML_INCLUDES=${ocaml}/lib/ocaml/caml" ];
> +  buildInputs = [ ncurses ];
> +
> +  makeFlags = [
> +    "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
> +    "WITHBIGARRAY=bigarray.cma"
> +    "WITHUNIX=unix.cma"

The original `WITHBIGARRAY` includes `-lbigarray`, which [should be dropped](https://github.com/bcpierce00/unison/commit/23bf53e5c28d5e0b42735c6da36385f3d1de8d36) since OCaml 4.08. The third is indeed not necessary, thanks! Would you like me to convert it to a patch?
