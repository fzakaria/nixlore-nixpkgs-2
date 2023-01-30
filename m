From: "leolavaur" <leolavaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Mon, 30 Jan 2023 19:35:10 +0000
Message-ID: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632
X-GitHub-Login: leolavaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I've made my custom LaTeX package that I pretty much use in all my projects, following the example in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-custom-packages). This is all done in a flake so I can import it directly in my other flake-based projetcs:
```nix
inputs = {
    # ...
    mypkg = {
      # ...
    };
  };
# ...
(texlive.combine {
  inherit (texlive) scheme-small latexmk ieeetran biblatex-ieee;
  inherit (mypkg) mypkg_tex;
})
```
However, `mypkg` relies on a lot of both TeXLive and Nixpkgs dependencies, and I've found no way to install these dependencies from a document's flake. I've tried the following so far:
- Adding packages (from both TeXLive and Nixpkgs) to `nativeBuildInputs` in `mypkg`'s derivation;
- Writing a *combined* list using `texlive.combine` and having it in my flake's output;
- Writing a collection by putting TeXLive packages as `{ pkgs = [ list of packages ]}`, not sure whether it works like that...;
- Passing a *combined* TeXLive package in another `texlive.combine` call.

From what I can tell, you cannot have multiple *combined* packages in your `buildInputs`, neither can you compose calls to `combine`. Is there a documented way somewhere?

Thank you for your help, I hope this can serve improving the docs somewhere.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

Ideally, the method for providing said dependencies should be detailed in the manual, in the same *Custom packages* section.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213632
