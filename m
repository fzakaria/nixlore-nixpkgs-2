From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Fri, 17 Nov 2023 23:14:26 +0000
Message-ID: <171202.rc1397980233@nixpkgs.nixlore.dev>
In-Reply-To: <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.patch.edb7e6721678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1397980233
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, coq
> +, imagemagick
> +, python3
> +}:
> +
> +# Jupyter console:
> +# nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel coq-kernel.definition'
> +

you put this in every one of your contribution but I am not a fan as it can get outdated pretty quickly. I think it's best to add a test in passthru.test that just tries to build the package as is done for neovim (if you want an example) and/or improve the documentation: either in the manual or in a README for jupyter that you could link here as a comment.
The `with import <nixpkgs> {};` tends to be outdated as a syntax so better not spread it.
