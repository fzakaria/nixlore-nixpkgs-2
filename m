From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] elmPackages: update
Date: Thu, 05 Oct 2023 16:05:16 +0000
Message-ID: <259186.rc1347664424@nixpkgs.nixlore.dev>
In-Reply-To: <259186.rc1347562302@nixpkgs.nixlore.dev>
References: <259186@nixpkgs.nixlore.dev> <259186.rc1347562302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186#discussion_r1347664424
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -247,11 +247,12 @@ in lib.makeScope pkgs.newScope (self: with self; {
> [...]
>              patch $out/lib/node_modules/elm-pages/generator/src/codegen.js ${./packages/elm-pages-fix-read-only.patch}
> +            patch $out/lib/node_modules/elm-pages/generator/src/init.js ${./packages/elm-pages-fix-init-read-only.patch}
>            '';
>  
>            postFixup = ''
>              wrapProgram $out/bin/elm-pages --prefix PATH : ${
> -              with pkgs.elmPackages; lib.makeBinPath [ elm elm-review elm-optimize-level-2 ]
> +              with pkgs.elmPackages; lib.makeBinPath [ elm elm-review elm-optimize-level-2 lamdera ]

I think we should not include unfree packages by default. Nothing against the unfree software or lamdera specifically but this should be user opt-in. It's expected that by default nixpkgs won't attempt to add unfree software.

That's being said I think this package should be BSD-3-Clause right? Just the service itself is unfree.
