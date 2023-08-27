From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Sun, 27 Aug 2023 18:19:54 +0000
Message-ID: <245340.rc1306703801@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276729149@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276729149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1306703801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -8,8 +8,11 @@
> [...]
> 
> -# To test:
> -# $(nix-build --no-out-link -E 'with import <nixpkgs> {}; jupyter.override { definitions = { clojure = clojupyter.definition; }; }')/bin/jupyter-notebook
> +# Jupyter console:
> +# nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel clojupyter.definition'
> +
> +# Jupyter notebook:
> +# nix run --impure --expr 'with import <nixpkgs> {}; jupyter.override { definitions = { clojure = clojupyter.definition; }; }'

> I hate to break it to you but looking at other people's NixOS configs isn't the most beginnery activity either :P

also from documentation etc

> Incidentally, do you have some kind of tool that lints a PR and then automatically adds the suggestions on GitHub? Just curious.

no, I don't know why people keep thinking that
