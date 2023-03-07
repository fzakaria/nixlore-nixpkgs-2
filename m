From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 22:26:10 +0000
Message-ID: <219993.rc1128672832@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128165779@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128165779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128672832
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

Oh thanks! I already knew what ELPA stands for, but my misunderstanding was thinking ELPA was more structured like other package formats. I didn't realize it could just be an archive of the lisp file(s) without required metadata like `<PACKAGE NAME>-pkg.el` (and that `package-unpack` automatically generates the autoloads file).

I still don't think using `elpaBuild` is the right approach though. I want to hard-code the python dependencies and run tests, but `elpaBuild` doesn't support that because all it does is run `package-unpack` on the `$src` tarball and doesn't actually run the `unpackPhase`.

It looks like maybe we could generate a tarball and hand it off to `elpa2nix.nix` like `melpaBuild` does though?
