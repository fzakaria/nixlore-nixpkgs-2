From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 20:02:03 +0000
Message-ID: <219993.rc1128494854@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128165779@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128165779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128494854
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

I suggest
1. using `elpaBuild` instead of `trivialBuild`,
2. using `postInstall` (or `preInstall`) instead of `installPhase`
