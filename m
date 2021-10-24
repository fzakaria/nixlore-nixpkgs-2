From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Sun, 24 Oct 2021 09:42:04 +0000
Message-ID: <142727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Also add kroki plugin for diagrams and mathjax plugin for latex math in pdfs.

To add it with plugins:
```nix
environment.systemPackages = with pkgs; [
  (asciidoctor-web-pdf.override {
    plugins = with asciidoctor-web-pdf-plugins; [ kroki mathjax ];
  })
];
```
To generate pdf slides, run e.g. with `asciidoctor-web-pdf -r asciidoctor-kroki -r @djencks/asciidoctor-mathjax --template-require /path/to/slides-template.js slides.adoc` where `slides-template.js` is from `/nix/store/<hash>-asciidoctor-pdf-unstable-2021-10-23/libexec/asciidoctor-pdf/deps/asciidoctor-pdf/examples/slides/`.

Latex math can be rendered with
```adoc
[latexmath]
++++
\int_a^b 1 = b - a
++++
```
I tried out asciidoc inspired by https://discourse.nixos.org/t/markdown-vs-asciidoctor/15583 and it looks quite useful to make presentations with latex-like capabilities but a lot easier to use, so I decided to package it.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142727
base-commit: 0b9e3edac812a899b01d22c4160d76ad1037edf9
