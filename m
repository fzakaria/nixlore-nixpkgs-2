From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sphinx: 5.3.0 -> 7.2.6
Date: Fri, 27 Oct 2023 01:02:34 +0000
Message-ID: <259350.c1782134684@nixpkgs.nixlore.dev>
In-Reply-To: <259350@nixpkgs.nixlore.dev>
References: <259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259350#issuecomment-1782134684
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says ce209976f569f4e62c406fa3b4344c8e9b23830f `sphinx: 5.3.0 -> 7.2.6` caused build failures in `staging-next` for at least `python3.pkgs.breathe`, `libcamera`, `ghc`.

`libcamera` fails as:

```
[153/158] Generating Documentation/documentation with a custom command
FAILED: Documentation/html
/nix/store/dzsd3p2zpvkdq4z72vh1yfqcysyhllim-python3.11-sphinx-7.2.6/bin/sphinx-build -D release=v0.0.5 -q -W -b html /build/libcamera/Documentation Documentation/html
/nix/store/m6b4x4a5dk83rhzf293xq5csjcj4nlgn-python3.11-sphinxcontrib-applehelp-1.0.2/lib/python3.11/site-packages/sphinxcontrib/applehelp/__init__.py:24: RemovedInSphinx80Warning: The alias 'sphinx.util.SkipProgressMessage' is deprecated, use 'sphinx.util.display.SkipProgressMessage' instead. Check CHANGES for Sphinx API modifications.
  from sphinx.util import SkipProgressMessage, progress_message
/nix/store/m6b4x4a5dk83rhzf293xq5csjcj4nlgn-python3.11-sphinxcontrib-applehelp-1.0.2/lib/python3.11/site-packages/sphinxcontrib/applehelp/__init__.py:24: RemovedInSphinx80Warning: The alias 'sphinx.util.progress_message' is deprecated, use 'sphinx.util.display.progress_message' instead. Check CHANGES for Sphinx API modifications.
  from sphinx.util import SkipProgressMessage, progress_message
/nix/store/kbwpk8fvpg3c7xz68cnh9cd46r69jx5c-python3.11-sphinxcontrib-htmlhelp-2.0.0/lib/python3.11/site-packages/sphinxcontrib/htmlhelp/__init__.py:26: RemovedInSphinx80Warning: The alias 'sphinx.util.progress_message' is deprecated, use 'sphinx.util.display.progress_message' instead. Check CHANGES for Sphinx API modifications.
  from sphinx.util import progress_message

Theme error:
An error happened in rendering the page api-html/index.
Reason: UndefinedError("'style' is undefined")
```
