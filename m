From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Tue, 09 Nov 2021 18:46:00 +0000
Message-ID: <143320.rc745910965@nixpkgs.nixlore.dev>
In-Reply-To: <143320.patch.b5ff2b6743ce@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.patch.b5ff2b6743ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r745910965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/protocol-make.nix b/pkgs/development/ocaml-modules/tezos/protocol-make.nix
> @@ -0,0 +1,94 @@
> [...]
> +    pname = "tezos-protocol-${protocol-name}";
> +    inherit (tezos-stdlib) version useDune2;
> +    src = "${src}/lib_protocol";
> +
> +    preBuild = ''
> +      rm dune
> +      cp -f ${tezos-protocol-compiler.src}/dune_protocol dune
> +      sed -i.back -e s/-nostdlib//g dune.inc

Please use substituteInPlace and we also don't need a backup.
