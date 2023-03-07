From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 19:57:17 +0000
Message-ID: <219993.rc1128489576@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128165779@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128165779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128489576
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    mkfifo test.log
> +    cat < test.log &
> +    HOME=$(mktemp -d) python -m test.test
> +
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''

> but this isn't an elpa package so that doesn't really make any sense.

ELPA stands for emacs lisp package aechive and [A package archive is simply a directory in which the package files, and associated files, are stored.][info]. [GNU ELPA][gnu], [GNU-devel ELPA][gnud], [MELPA][melpa] and your self-hosted MELPA, all are ELPAs. A local directory can also be an ELPA.

> We could install lsp-bridge to the elpa directory 

There is no problem to do so. For example, MELPA packages are also installed there.

https://github.com/NixOS/nixpkgs/blob/7eeb326217be38cf0c86e38edf1ec57aa2a974be/pkgs/build-support/emacs/melpa.nix#L101

[info]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Package-Archives.html
[gnu]: https://elpa.gnu.org/
[gnud]: https://elpa.gnu.org/devel/index.html
[melpa]: https://melpa.org/#/
