From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: fix some packages for cross-compilation
Date: Mon, 08 Nov 2021 15:19:56 +0000
Message-ID: <145033.rc744826358@nixpkgs.nixlore.dev>
In-Reply-To: <145033.patch.ceebd60ceffb@nixpkgs.nixlore.dev>
References: <145033@nixpkgs.nixlore.dev> <145033.patch.ceebd60ceffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145033#discussion_r744826358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt/default.nix b/pkgs/development/ocaml-modules/lwt/default.nix
> @@ -17,8 +17,8 @@ buildDunePackage rec {
>      sha256 = "0cq2qy23sa1a5zk6nja3c652mp29i84yfrkcwks6i8sdqwli36jy";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ cppo dune-configurator ]
> +  nativeBuildInputs = [ pkg-config cppo dune-configurator ];
> +  buildInputs = [ ]
>     ++ optional (!versionAtLeast ocaml.version "4.08") ocaml-syntax-shims

```suggestion
  buildInputs = optional (!versionAtLeast ocaml.version "4.08") ocaml-syntax-shims
```
