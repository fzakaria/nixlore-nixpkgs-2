From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 01:07:51 +0000
Message-ID: <213222.rc1090098433@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.d20823ea511c@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.d20823ea511c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090098433
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
> +    runHook postInstall
> +  '';
> +  postInstall = ''
> +    mv $out/bin/sail $out/bin/.sail_wrapped
> +    makeWrapper $out/bin/.sail_wrapped $out/bin/sail --set SAIL_DIR $out/share/sail

use `wrapProgram`
