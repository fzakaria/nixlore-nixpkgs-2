From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: don't wait configurePhase to set OCAMLFIND_DESTDIR
Date: Sun, 23 Jan 2022 13:17:57 +0000
Message-ID: <152276.rc790275490@nixpkgs.nixlore.dev>
In-Reply-To: <152276.rc780779637@nixpkgs.nixlore.dev>
References: <152276@nixpkgs.nixlore.dev> <152276.rc780779637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152276#discussion_r790275490
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
> @@ -36,15 +36,21 @@ stdenv.mkDerivation rec {
> [...]
>            mkdir -p $OCAMLFIND_DESTDIR
>          fi
>      }
>  
> +    # run for every buildInput
>      addEnvHooks "$targetOffset" addOCamlPath
> +    # run before configurePhase, even without buildInputs, and not in nix-shell
>      preConfigureHooks+=(createOcamlDestDir)

done
