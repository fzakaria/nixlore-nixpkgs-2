From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tree-sitter packages don't work
Date: Sun, 28 Nov 2021 17:26:15 +0000
Message-ID: <108089.c981121716@nixpkgs.nixlore.dev>
In-Reply-To: <108089@nixpkgs.nixlore.dev>
References: <108089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108089#issuecomment-981121716
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've been looking into this a bit and kind of understand what should be done, but haven't been able to create enough code for a working PR yet.

So, basically what you want is to build a rust package from here:
https://github.com/emacs-tree-sitter/elisp-tree-sitter/tree/master/core

The result of the build is `libtsc_dyn.(dll|so|dylib)` and this needs to be built as a dependency for `emacsPackages.tree-sitter` so the file is available for it as `tsc_dyn.(dll|so|dylib)`. I think it should be enough to link whatever file gets compiled from `tsc` to the `${pkgs.emacsPackages.tree-sitter}/bin` if I read the code correctly.

Then, the next is to link all the compiled tree-sitter grammars for the emacs package to find, something copied from how the neovim plugin does this:

```nix
tree-sitter = super.tree-sitter.overrideAttrs (attrs: {
  postInstall =
    let
      grammars = with pkgs; tree-sitter.withPlugins (plugins: tree-sitter.allGrammars);
    in
    ''
      ln -s ${grammars} $out/share/emacs/site-lisp/elpa/tree-sitter-${attrs.version}/bin
    '';
});
```

I'm not completely sure where to build all these packages and I'm running out of my personal time to get this working together. What I see in the current state is many packages linking `tsc` as a dependency, but `tsc` is just building the `elisp-tree-sitter` emacs package, not using `cargo` to build whatever is in the `core` directory and linking the resulting library for the lisp libraries.

And the grammars are already in the nixpkgs, you just need to link them to a place where the emacs tree-sitter plugin can find them.
