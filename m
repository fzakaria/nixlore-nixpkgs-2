From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ppx=5Fimport:_1.7.1_=E2=86=92_1.8?= =?utf-8?q?.0?=
Date: Wed, 17 Mar 2021 11:46:51 +0000
Message-ID: <116076.rc595942167@nixpkgs.nixlore.dev>
In-Reply-To: <116076.rc594757813@nixpkgs.nixlore.dev>
References: <116076@nixpkgs.nixlore.dev> <116076.rc594757813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116076#discussion_r595942167
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -1,28 +1,25 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [
> -    ppxlib ppx_tools_versioned ocaml-migrate-parsetree
> +    ppx_tools_versioned ocaml-migrate-parsetree
>    ];
>  
> -  doCheck = true;

I've managed to get it to work, apparently the `ppx_deriving` plugins need propagation of `ppxlib`. The two commits to make it work can be found here: <https://github.com/vbgl/nixpkgs/pull/4>
