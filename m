From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: copy package.json to support phoenix builds
Date: Sun, 03 Sep 2023 22:45:48 +0000
Message-ID: <240354.r1608588808@nixpkgs.nixlore.dev>
In-Reply-To: <240354@nixpkgs.nixlore.dev>
References: <240354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240354#pullrequestreview-1608588808
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With or without this change, running `mix assets.deploy --no-deps-check` in the postBuild step produces the same error.
```
✘ [ERROR] Could not resolve "phoenix_html"

    js/app.js:19:7:
      19 │ import "phoenix_html"
         ╵        ~~~~~~~~~~~~~~

  You can mark the path "phoenix_html" as external to exclude it from the bundle, which will remove this error.

✘ [ERROR] Could not resolve "phoenix"

    js/app.js:21:21:
      21 │ import {Socket} from "phoenix"
         ╵                      ~~~~~~~~~

  You can mark the path "phoenix" as external to exclude it from the bundle, which will remove this error.

✘ [ERROR] Could not resolve "phoenix_live_view"

    js/app.js:22:25:
      22 │ import {LiveSocket} from "phoenix_live_view"
         ╵                          ~~~~~~~~~~~~~~~~~~~

  You can mark the path "phoenix_live_view" as external to exclude it from the bundle, which will remove this error.

3 errors
** (Mix) `mix esbuild default --minify` exited with 1
```
Seems like esbuild needs more than just the package.json file. It requires the actual unbuilt  assets.

Maybe buildMix can copy the full source into derivation under `/lib/erlang/lib/<package>/src` or similar?
