From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.treesit-grammars: init fake package
Date: Tue, 16 May 2023 16:37:52 +0000
Message-ID: <230751.c1550009697@nixpkgs.nixlore.dev>
In-Reply-To: <230751@nixpkgs.nixlore.dev>
References: <230751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230751#issuecomment-1550009697
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works well for me. Thanks!

I've noticed that in addition to `libtree-sitter-*.so` the resulting derivation contains also:
```
libmarkdown_inline.so -> /nix/store/pbyd7m44l79jbg9q0mjjnjg7vcp78svi-markdown_inline-grammar-0.20.8/parser
liborg.so -> /nix/store/8wsmj257ifn6n5vj0ir405pphi12bdpa-org-grammar-0.20.8/parser
```
However, I don't think it can cause big problems other than not being able to load those grammars. And in case of org, emacs users will probably not want to use it.

Also, when one wants to use this with `emacsUnstable` (or maybe also `emacsGit`) from emacs-overlay, it is necessary to override the `passtthru` attribute and set `treeSitter` to `true`. Without that, `treesit-extra-load-path` variable is not set by the emacs wrapper. See [this commit in my config](https://github.com/wentasah/nix-conf/commit/d9e11f1a2291f252efb1bc794c39a8b2c0b93ffe).
