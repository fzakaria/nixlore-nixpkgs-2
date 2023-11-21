From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Tue, 21 Nov 2023 23:44:54 +0000
Message-ID: <171202.rc1401339411@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1397979118@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1397979118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1401339411
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, stdenv
> +, callPackage
> +, runCommand
> +, makeWrapper
> +, coq
> +, imagemagick
> +, python3
> +}:

Hmm, I think that may not be the best idea here, for the following two reasons:

1. I think there are significant advantages to keeping the Jupyter kernels together in a common folder. In the past they've been somewhat fragmented through the codebase, and it makes it hard to refactor them together in a consistent way. I'd like to do more PRs to improve their cleanliness and ergonomics, and it may involve factoring out common code.
2. This `pkgs/by-name` effort sounds like it is for top-level packages. I wouldn't describe these kernels as top-level packages. I think we want to work toward a world where the kernels are consolidated into a common little package set and there's some nice machinery for launching notebooks/console/etc. with your desired subset of kernels. My `jupyter-console.withSingleKernel` PR was a first step in this direction. Perhaps the full set of kernels should be exposed in a top-level `jupyter-kernels` attrset, but they're not much use on their own at the top level.
