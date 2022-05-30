From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Mon, 30 May 2022 12:46:21 +0000
Message-ID: <174985.rc884794939@nixpkgs.nixlore.dev>
In-Reply-To: <174985.rc884743140@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev> <174985.rc884743140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#discussion_r884794939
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

it might be the case that node2nix builder doesn't support this. I haven't tried it. In that case it would be fine to keep it as is.
