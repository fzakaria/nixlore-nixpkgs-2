From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Tue, 28 Sep 2021 11:15:42 +0000
Message-ID: <134424.rc717471896@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r717471896
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/getopt/default.nix b/pkgs/development/ocaml-modules/getopt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    findlib
> +    ocamlbuild
> +  ];
> +
> +  doCheck = true;
> +  createFindlibDestdir = true;
> +
> +  meta = {

This is missing a `platforms` field.
```suggestion
  meta = {
    inherit (ocaml.meta) platforms;
```
