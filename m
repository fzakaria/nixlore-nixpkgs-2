From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Tue, 21 Nov 2023 23:48:51 +0000
Message-ID: <171202.rc1401341845@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1397980233@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1397980233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1401341845
X-GitHub-Login: thomasjm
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

Tests already exist; the kernels are built as part of the `jupyter-all` derivation.

I agree this isn't the best place for documentation. As part of the effort to make the kernels more organized and homogeneous, I'd like to have nice ways of launching them which are explained in the manual. As things are still a little fragmentary, I think it's useful to keep these comments at the top explaining how to launch each particular kernel. But removing them is definitely part of my multi-step plan :)

Would you be happier with `with import ./. {};` ?
