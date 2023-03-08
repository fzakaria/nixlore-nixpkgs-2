From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Wed, 08 Mar 2023 10:35:07 +0000
Message-ID: <219993.rc1129239005@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128165779@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128165779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1129239005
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

> I didn't realize it could simply be an archive of the lisp file(s) without required metadata like <PACKAGE NAME>-pkg.el (and that package-unpack automatically generates the autoloads file)

A [multi-file package][mfp] has some requirements and one of them is a `NAME-pkg.el` file. `NAME-pkg.el` can only be auto-generated for a [simple package][sp].

> I still don't think using elpaBuild is the right approach though. I want to hard-code the python dependencies and run tests, but elpaBuild doesn't support that because all it does is run package-unpack on the $src tarball and doesn't actually run the unpackPhase.

Oh, I see, `elpaBuild` is not very suitable for this package.

Then I suggest
1. making a tarball which satisfies the requirements of a [multiple file package][mfp],
2. manually running this code
```bash
emacs --batch -Q -l ${./elpa2nix.el} \
  -f elpa2nix-install-package \
  "$path_to_tarball" "$out/share/emacs/site-lisp/elpa"
```
> It looks like maybe we could generate a tarball and hand it off to elpa2nix.nix like melpaBuild does though?

Yeah.

> I'm still not sure if this problem should block merging this PR because it's a wider issue

I don't think it's a blocker neither. It is good to have and can be done without much effort.

[mfp]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Multi_002dfile-Packages.html
[sp]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Simple-Packages.html
