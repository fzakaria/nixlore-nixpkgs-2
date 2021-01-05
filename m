From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 00:01:23 +0000
Message-ID: <105877.rc551640436@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550700096@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550700096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551640436
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
> @@ -1,62 +1,32 @@
> [...]
> -
> -  nativeBuildInputs = [ which ];
> -  buildInputs = [ coq ];
> +{ stdenv, lib, mkCoqDerivation, which, autoconf
> +, coq, coquelicot, flocq, mathcomp
> +, bignums ? null, version ? null }:
> +
> +let contribs = "$out/lib/coq/${coq.coq-version}/user-contrib"; in

Not anymore indeed, this was refactor as the attribute ` useMelquiondRemake`
