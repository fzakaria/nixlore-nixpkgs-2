From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ssl: 0.5.10 -> 0.5.11
Date: Sun, 31 Jul 2022 17:20:44 +0000
Message-ID: <182758.rc934016226@nixpkgs.nixlore.dev>
In-Reply-To: <182758.rc934007342@nixpkgs.nixlore.dev>
References: <182758@nixpkgs.nixlore.dev> <182758.rc934007342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182758#discussion_r934016226
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
> @@ -1,30 +1,38 @@
> [...]
>  
> -  useDune2 = true;
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ dune-configurator ];
> -  propagatedBuildInputs = [openssl];
> +  propagatedBuildInputs = [ openssl ];
> +
> +  doCheck = true;

> Did you build all versions?

Yes.

> Is there a good way to build all versions?

None that I am aware of.

> I mostly use `nixpkgs-review pr` and test latest.

If you had run `nixpkgs-review` this time, you would have spotted that `opa` was gone. Investigating this lead to the suggested fix.
