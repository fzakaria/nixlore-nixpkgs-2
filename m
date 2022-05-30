From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Mon, 30 May 2022 13:13:18 +0000
Message-ID: <174985.rc884818976@nixpkgs.nixlore.dev>
In-Reply-To: <174985.rc884743140@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev> <174985.rc884743140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#discussion_r884818976
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -212,6 +212,32 @@ in lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +          buildInputs = old.buildInputs ++ [ pkgs.makeWrapper ];
> +
> +          # can't use `patches = [ <patch_file> ]` with a nodePkgs derivation;
> +          # need to patch in one of the build phases instead.
> +          # see upstream issue https://github.com/dillonkearns/elm-pages/issues/305 for dealing with the read-only problem
> +          preFixup = ''
> +            patch $out/lib/node_modules/elm-pages/generator/src/codegen.js ${./packages/elm-pages-fix-read-only.patch}
> +          '';

I believe there is even `patchPhase` but again I'm now not sure if it works with derivations from node2nix. I don't think postInstall is the right place for applying patches even though in this case it would be possible. I would try `patchPhase` and if that doesn't work I would keep it in `preFixup`
