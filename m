From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:28:03 +0000
Message-ID: <105877.rc550700096@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550700096
X-GitHub-Login: vbgl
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

Is this variable used somewhere?
