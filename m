From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megam: add darwin support
Date: Thu, 12 Jan 2023 20:42:28 +0000
Message-ID: <209898.rc1068634786@nixpkgs.nixlore.dev>
In-Reply-To: <209898.rc1067671456@nixpkgs.nixlore.dev>
References: <209898@nixpkgs.nixlore.dev> <209898.rc1067671456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209898#discussion_r1068634786
X-GitHub-Login: Et7f3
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

No it is fine. My comment was only for the removed line.
