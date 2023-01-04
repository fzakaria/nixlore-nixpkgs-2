From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.3 -> 2.1.4
Date: Wed, 04 Jan 2023 19:13:41 +0000
Message-ID: <208957.rc1061805458@nixpkgs.nixlore.dev>
In-Reply-To: <208957.patch.b3f148a4d072@nixpkgs.nixlore.dev>
References: <208957@nixpkgs.nixlore.dev> <208957.patch.b3f148a4d072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208957#discussion_r1061805458
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -67,21 +71,24 @@ let
> [...]
> -  version = "2.1.3";
> +  version = "2.1.4";
>  
>    nativeBuildInputs = [ makeWrapper unzip ];
> -  buildInputs = [ curl ncurses ocaml getconf ] ++ lib.optional stdenv.isLinux bubblewrap;
> +  buildInputs = [ curl ncurses ocaml getconf ]
> +    ++ lib.optionals stdenv.isLinux [ bubblewrap ]
> +    ++ lib.optionals stdenv.isDarwin [ Foundation ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ CoreServices Foundation ];
```
