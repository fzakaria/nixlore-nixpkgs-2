From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 16:33:10 +0000
Message-ID: <219993.rc1128165779@nixpkgs.nixlore.dev>
In-Reply-To: <219993.patch.861156414d40@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.patch.861156414d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128165779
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

Is it possible to support `;;;###autoload` as what `elpaBuild` [does][1]?

[1]: https://github.com/NixOS/nixpkgs/blob/acc86a93168e272538f4ce459eaef3f58848ebd0/pkgs/build-support/emacs/elpa.nix#L26
