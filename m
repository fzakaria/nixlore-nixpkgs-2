From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Thu, 28 Oct 2021 14:39:59 +0000
Message-ID: <143320.rc738463500@nixpkgs.nixlore.dev>
In-Reply-To: <143320.patch.b5ff2b6743ce@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.patch.b5ff2b6743ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r738463500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/protocol-make.nix b/pkgs/development/ocaml-modules/tezos/protocol-make.nix
> @@ -0,0 +1,95 @@
> [...]
> +, tezos-protocol-updater
> +, tezos-shell
> +, protocol-name
> +}:
> +
> +let
> +  underscore_name = builtins.replaceStrings ["-"] ["_"] protocol-name;
> +  src = "${tezos-stdlib.base_src}/src/proto_${underscore_name}";

```suggestion
  src = "${tezos-stdlib.base_src}/src/proto_${lib.replaceStrings ["-"] ["_"] protocol-name}";
```
