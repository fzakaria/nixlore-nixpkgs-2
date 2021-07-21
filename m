From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Wed, 21 Jul 2021 16:27:49 +0000
Message-ID: <130640.rc674146993@nixpkgs.nixlore.dev>
In-Reply-To: <130640.rc673991720@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev> <130640.rc673991720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r674146993
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/protocol-008-PtEdo2Zk.nix b/pkgs/development/ocaml-modules/tezos/protocol-008-PtEdo2Zk.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildDunePackage {
> +  pname = "tezos-protocol-008-PtEdo2Zk";
> +  inherit (tezos-stdlib) version src useDune2 doCheck;
> +
> +  preBuild = ''
> +    rm -rf vendors
> +    sed -i.back -e s/-nostdlib//g src/proto_008_PtEdo2Zk/lib_protocol/dune.inc

Didn't know about this, just copied from the opam build
