From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] elmPackages: update
Date: Thu, 05 Oct 2023 14:57:05 +0000
Message-ID: <259186.rc1347562302@nixpkgs.nixlore.dev>
In-Reply-To: <259186.patch.d5b901282e31@nixpkgs.nixlore.dev>
References: <259186@nixpkgs.nixlore.dev> <259186.patch.d5b901282e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186#discussion_r1347562302
X-GitHub-Login: PedroHLC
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

I'm considering reverting this one, since we're "prefixing" PATH, the user can add lamdera themselves. (context: lamdera is UNFREE).

WDYT?
