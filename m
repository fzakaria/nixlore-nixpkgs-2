From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Sun, 12 Mar 2023 10:38:22 +0000
Message-ID: <219993.c1465155069@nixpkgs.nixlore.dev>
In-Reply-To: <219993@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#issuecomment-1465155069
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau 
> It was kind of a pain to figure out how everything fit together without docs

Agreed.  Although there are some docs about how to use Emacs in nixos and nixpkgs manual, there are no docs about Emacs packaging.  Adding such docs, e.g., the differences and intended use cases of different builders, is a huge improvement.

> elpaBuild doesn't actually build ELPAs, it only "installs" them. I think it'd make sense to extend this to support building ELPAs from source

I am no ELPA expert.  But given that only a few overridings are needed for [GNU ELPA][gnuelpa] and [NonGNU ELPA][nongnuelpa], I would say that `elpaBuild` does its job well for packages meeting the [requirements of Emacs packages][manual-emacs-package], which `lsp-bridge` fails to meet.  It seems most ELPA packages do not need a `buildPhase`.  And for those do needing a `buildPhase`, you can always do some overriding like [this][override].

> melpaBuild is the only builder that actually builds ELPAs from a source repo (using [melpa's package-build tools](https://github.com/melpa/package-build))

IIUC, the main goal of `package-build` is to generate valid packages to install for those failing to meet the [requirements of Emacs packages][manual-emacs-package].

> it's pretty clunky to use for manual packages. You need to specify a receipe that points to the src repo (even though Nix already handles fetching the source) and it silently skips the build step if you leave out the commit arg.

This is another thing that can be improved, e.g., quitting the build if `$commit` is not specified.


To sum up, your bad experience of packaging `lsp-bridge` comes from two aspects:

1. lack of docs for different builders in nixpkgs,
2. `lsp-bridge` itself does not good for packaging: it does not meet the requirements of Emacs packages and then it's not on MELPA.

The good news is these two aspects can both be improved.

[override]: https://github.com/NixOS/nixpkgs/blob/98a55cb0fed399dd6e2a9cb89e3750d6738873f7/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix#L97
[gnuelpa]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
[nongnuelpa]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
[manual-emacs-package]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Packaging.html
