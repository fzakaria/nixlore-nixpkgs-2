From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ctypes: 0.17.1 -> 0.18.0
Date: Mon, 08 Mar 2021 07:30:08 +0000
Message-ID: <115290.rc589217349@nixpkgs.nixlore.dev>
In-Reply-To: <115290.patch.16377dbd826f@nixpkgs.nixlore.dev>
References: <115290@nixpkgs.nixlore.dev> <115290.patch.16377dbd826f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115290#discussion_r589217349
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
> @@ -147,6 +147,10 @@ rec {
>      meta.description = "Async wrappers for SSL";
>      buildInputs = [ dune-configurator ];
>      propagatedBuildInputs = [ async ctypes openssl ];
> +    # in ctypes.foreign 0.18.0 threaded and unthreaded have been merged
> +    postPatch = ''
> +      sed -i 's/ctypes.foreign.threaded/ctypes.foreign/g' bindings/dune

Same question about `substituteInPlace`.
