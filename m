From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Tue, 03 May 2022 16:26:07 +0000
Message-ID: <171019.rc863956990@nixpkgs.nixlore.dev>
In-Reply-To: <171019.rc862375191@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.rc862375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r863956990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +    findlib
> +    menhir
> +    ocaml_pcre
> +    parmap
> +    stdcompat
> +    python3
> +    ncurses
> +    pkg-config

I think OCaml tooling might just handling `strictDeps` incorrectly. [When I updated it](https://github.com/NixOS/nixpkgs/commit/276e59eefa0e2677cde603c1312458029ce7b800), I moved few more things to `nativeBuildInputs` – `pkg-config` should definitely be there, and I believe `menhir` is only used to generate parser code at build time. But I am not 100% on the OCaml deps, even though I hunted through the build files quite a bit.
