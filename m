From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Fri, 25 Aug 2023 17:53:00 +0000
Message-ID: <245340.rc1305972671@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276729149@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276729149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1305972671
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

You don't need to be an expert in nix to know this, a beginner should know this otherwise they will have some trouble looking at other peoples nixos configs.
