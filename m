From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: `idris2-lsp` - Idris 2 Language Server
Date: Fri, 03 Feb 2023 20:14:15 +0000
Message-ID: <214412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214412
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`idris2-lsp` is a [Language Server](https://microsoft.github.io/language-server-protocol/) for [Idris 2](https://www.idris-lang.org/), the dependently typed functional programming language.

I have attempted to package the language server [here](https://gist.github.com/phijor/57c9a0a0ab233b8da54992b41001a475), but have run into an issue: The current Nix package for Idris2 does not install the _Compiler API_ (Idris) package, `idris2api`. This package is require to build the language server. Currently, I "fix" this issue by installing it in `postInstall`:

```nix
  idris2 = pkgs.idris2.overrideAttrs (attrs: {
    postInstall =
      ''
        $out/bin/idris2 --install idris2api.ipkg
      ''
      + (attrs.postInstall or "");
  });
```

I'd like to know what the proper way of patching `idris2` would be.

Pinging @wchresta @fabianhjr who are listed as maintainers of Idris in nixpkgs.

**Metadata**

* homepage URL: https://github.com/idris-community/idris2-lsp
* source URL: https://github.com/idris-community/idris2-lsp
* license: BSD-3-Clause license
* platforms: Anything that runs Idris 2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214412
