From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 19:11:14 +0000
Message-ID: <219993.rc1128427511@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128165779@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128165779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128427511
X-GitHub-Login: kira-bruneau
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

After looking into this more, I don't really see a good way to do this on just lsp-bridge without special hacks.

- We could install lsp-bridge to the `elpa` directory so Emacs knows to automatically pickup the autoloads - but this isn't an `elpa` package so that doesn't really make any sense.
- Or we could update the emacs wrapper to generate & activate autoloads for all packages (not just the ones maintained by an external package manager) - but in that case we might as well do it for all packages and not just lsp-bridge.
