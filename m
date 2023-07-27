From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Thu, 27 Jul 2023 21:54:03 +0000
Message-ID: <245340.rc1276855605@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276729149@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276729149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1276855605
X-GitHub-Login: thomasjm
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

I think it actually decreases the clarity slightly to use the trickier aspects of `override` like this. 

I had to double-check whether it results in the single `clojure` kernel, or the default kernel set *plus* `clojure`.

EDIT: I feel this way because this is not internal code, but code that's meant to be used by users who may not be experts on the Nix language so might not recognize this construct.
